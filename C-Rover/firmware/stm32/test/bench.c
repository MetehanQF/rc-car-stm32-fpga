#include "bench.h"

#include <string.h>

#define BYTE_US       87                /* 115200 baud */
#define PASS_US       250               /* one round of the main loop; the real one is faster */
#define TX_BUFFER     256               /* as in board/board.c */

static bench_t *b;                      /* the one that is running */

/* ------------------------------------------------------------------- sensors */
static unsigned word(const uint8_t *reg) { return (unsigned)(reg[0] << 8 | reg[1]); }

static uint64_t tof_budget_us(const tof_model_t *t)
{
    bool brief = t->reg[0x4B] == 0x14 && t->reg[0x60] == 0x07 && t->reg[0x63] == 0x05 && t->reg[0x69] == 0x38 &&
                 word(t->reg + 0x78) == 0x0705 && word(t->reg + 0x7A) == 0x0606;
    if (brief && word(t->reg + 0x5E) == 0x00D6 && word(t->reg + 0x61) == 0x006E) return 33000;
    if (!brief && word(t->reg + 0x5E) == 0x01CC && word(t->reg + 0x61) == 0x01F1) return 100000;
    return 0;                           /* no combination ST describes: this one never measures */
}

static void tof_restart_model(tof_model_t *t)
{
    memset(t->reg, 0, sizeof t->reg);
    t->address = TOF_ADDRESS;
    t->ready = false;
    t->next = 0;
    t->reg[0xDE] = 0x02;
    t->reg[0xDF] = 0x90;
}

static void tof_advance(tof_model_t *t)
{
    if (!t->powered || !t->next || b->us < t->next) return;
    double period = (double)((uint32_t)word(t->reg + 0x6C) << 16 | word(t->reg + 0x6E)) / (0x290 * 1.075) * 1000;
    uint64_t budget = tof_budget_us(t);
    t->next += period > (double)budget ? (uint64_t)period : budget;
    t->ready = !t->blind;
    t->reg[0x89] = (uint8_t)(0xE0 | t->status);         /* the upper bits mean something else */
    t->reg[0x96] = (uint8_t)(t->mm >> 8);
    t->reg[0x97] = (uint8_t)t->mm;
}

static bool tof_answers(const tof_model_t *t, uint8_t address)
{
    return t->fitted && t->powered && !t->mute && t->address == address && b->us - t->powered_at >= 1200;
}

static void tof_access(tof_model_t *t, const wire_job_t *j)
{
    if (!j->write) {
        t->reg[0xE5] = 3;
        t->reg[0x31] = (uint8_t)(2 | t->ready);
        for (unsigned i = 0; i < j->length; i++) j->data[i] = t->reg[(j->reg + i) & 0xFF];
        return;
    }
    for (unsigned i = 0; i < j->length; i++) t->reg[(j->reg + i) & 0xFF] = j->data[i];
    if (j->reg == 0x01) t->address = j->data[0];
    if (j->reg == 0x86 && (j->data[0] & 1)) t->ready = false;
    if (j->reg <= 0x87 && j->reg + j->length > 0x87) {
        bool on = t->reg[0x87] == 0x40, set_up = t->reg[0x2E] == 1 && t->reg[0x46] == 0x20 && t->reg[0x81] == 0x9B;
        t->next = on && set_up && tof_budget_us(t) ? b->us + tof_budget_us(t) + 10000 : 0;
    }
}

static void gyro_advance(gyro_model_t *g)
{
    if (g->reg[0x6B] & 0xC0 || b->us < g->next) return;                 /* asleep */
    static const double step[] = { 131, 65.5, 32.8, 16.4 };             /* per deg/s */
    g->next = b->us + (g->reg[0x1A] ? 1060U : 132U) * (1U + g->reg[0x19]);        /* its clock is not exact */
    double raw = g->turn_rate * 57.29577951 * step[g->reg[0x1B] >> 3 & 3];
    int16_t value = (int16_t)(raw > 32767 ? 32767 : raw < -32768 ? -32768 : raw + (raw < 0 ? -0.5 : 0.5));
    g->reg[0x47] = (uint8_t)((uint16_t)value >> 8);
    g->reg[0x48] = (uint8_t)value;
    g->reg[0x3A] = g->reg[0x38] & 1;
}

static void gyro_access(gyro_model_t *g, const wire_job_t *j)
{
    for (unsigned i = 0; i < j->length; i++) {
        unsigned reg = (j->reg + i) & 0x7F;
        if (j->write) { if (!g->deaf || reg < 0x19 || reg > 0x1B) g->reg[reg] = j->data[i]; }
        else {
            j->data[i] = g->reg[reg];
            if (reg == 0x3A) g->reg[reg] = 0;
        }
    }
    if (j->write && j->reg == 0x6B && (j->data[0] & 0x80)) {            /* the reset takes a while */
        memset(g->reg, 0, sizeof g->reg);
        g->reg[0x6B] = 0x40;
        g->next = b->us + 50000;
    }
}

/* ----------------------------------------------------------------------- I2C */
void i2c_begin(bus_t bus, uint8_t address, uint16_t reg, uint8_t reg_size, uint8_t *data, uint8_t length, bool write)
{
    wire_job_t *j = &b->job[bus];
    unsigned bytes = 1U + reg_size + length + (write ? 0 : 1);
    *j = (wire_job_t){ .running = true, .write = write, .address = address, .reg = reg, .data = data, .length = length,
                       .end = b->us + bytes * 9U * (bus == BUS_TOF ? 10U : 3U) };
}

static void i2c_finish(bus_t bus)
{
    wire_job_t *j = &b->job[bus];
    if (b->stuck[bus]) j->end = UINT64_MAX;
    if (!j->running || b->us < j->end) return;
    j->running = false;
    j->ok = false;
    b->luck = b->luck * 1664525U + 1013904223U;
    if (b->fail_one_in && (b->luck >> 16) % b->fail_one_in == 0) return;
    if (bus == BUS_GYRO) {
        if (b->gyro.fitted && !b->gyro.mute && j->address == GYRO_ADDRESS && (b->us >= b->gyro.next || !(b->gyro.reg[0x6B] & 0x40))) {
            gyro_access(&b->gyro, j);
            j->ok = true;
        }
        return;
    }
    for (unsigned i = 0; i < TOF_COUNT; i++) {
        if (!tof_answers(&b->tof[i], j->address)) continue;
        if (j->ok) b->clashes++;                        /* two of them talk at once */
        tof_access(&b->tof[i], j);
        j->ok = true;
    }
}

transfer_t i2c_state(bus_t bus)
{
    return b->job[bus].running ? TRANSFER_BUSY : b->job[bus].ok ? TRANSFER_DONE : TRANSFER_FAILED;
}

void i2c_reset(bus_t bus)
{
    b->job[bus].running = b->job[bus].ok = false;
    b->resets[bus]++;
}

void tof_power(unsigned index, bool on)
{
    tof_model_t *t = &b->tof[index];
    if (on && !t->powered) t->powered_at = b->us;
    if (!on) tof_restart_model(t);
    t->powered = on;
}

/* --------------------------------------------------------------------- board */
uint32_t board_ms(void) { return (uint32_t)(b->us / 1000); }
uint32_t board_us(void) { return (uint32_t)b->us; }
bool board_emergency(void) { return b->emergency; }
uint16_t board_battery_mv(void) { return b->battery_mv; }
void board_leds(leds_t on) { b->leds = on; }
void board_motors(int16_t left, int16_t right) { b->left = left; b->right = right; }

/* The darker the floor, the longer an eye takes to discharge; above nothing it is longer than anybody waits. */
void eyes_charge(bool on)
{
    if (b->charging && !on) b->let_go = b->us;
    if (on) b->empty = 0;
    b->charging = on;
}
uint8_t eyes_discharged(void)
{
    if (b->floor[1] > 0 && !b->charging)
        for (unsigned i = 0; i < EYES; i++) if (b->us - b->let_go >= b->eye_us[i]) b->empty |= (uint8_t)(1U << i);
    return b->empty;
}
bool corner_floor(bool left) { return b->floor[left ? 2 : 0] > 0; }

void board_watchdog_feed(void) { b->fed = b->us; }

bool board_read(port_t port, uint8_t *byte)
{
    queue_t *q = &b->to_board[port];
    if (q->out == q->in || b->us < q->next) return false;
    *byte = q->byte[q->out++ % sizeof q->byte];
    q->next = (b->us - q->next > 1000 ? b->us : q->next) + BYTE_US;
    return true;
}

void board_write(port_t port, const char *text, unsigned length)
{
    queue_t *q = &b->from_board[port];
    if (TX_BUFFER - (q->in - q->out) < length) { b->refused++; return; }
    while (length--) q->byte[q->in++ % sizeof q->byte] = (uint8_t)*text++;
}

void board_poll(void)
{
    for (unsigned i = 0; i < PORT_COUNT; i++) {
        queue_t *q = &b->from_board[i];
        while (q->out != q->in && b->us >= q->next) {
            uint8_t byte = q->byte[q->out++ % sizeof q->byte];
            q->next = (b->us - q->next > 1000 ? b->us : q->next) + BYTE_US;
            if (b->sent_length[i] < sizeof b->sent[i]) b->sent[i][b->sent_length[i]++] = byte;
        }
    }
}

/* ---------------------------------------------------------------------- */
void bench_restart(bench_t *bench)
{
    b = bench;
    for (unsigned i = 0; i < PORT_COUNT; i++) b->from_board[i].out = b->from_board[i].in;
    b->left = b->right = 0;
    b->fed = b->us;
    memset(b->job, 0, sizeof b->job);
    rover_init(&b->rover);
}

void bench_init(bench_t *bench)
{
    b = bench;
    memset(b, 0, sizeof *b);
    b->us = 1000;
    b->battery_mv = 12000;
    for (unsigned i = 0; i < FLOOR_COUNT; i++) b->floor[i] = 1;
    for (unsigned i = 0; i < EYES; i++) b->eye_us[i] = 600;
    b->gyro.fitted = true;
    b->gyro.reg[0x6B] = 0x40;
    for (unsigned i = 0; i < TOF_COUNT; i++) {
        b->tof[i] = (tof_model_t){ .fitted = true, .powered = true, .status = 4 };
        tof_restart_model(&b->tof[i]);
        b->tof[i].address = (uint8_t)(TOF_FIRST + (i + 1) % TOF_COUNT);     /* left over from before: all wrong */
    }
    bench_restart(b);
}

void bench_type(bench_t *bench, port_t port, const void *bytes, unsigned count)
{
    queue_t *q = &bench->to_board[port];
    for (const uint8_t *p = bytes; count--; p++) q->byte[q->in++ % sizeof q->byte] = *p;
}

/* Afterwards `sent` holds what arrived from the board during these milliseconds. */
void bench_run(bench_t *bench, unsigned ms)
{
    b = bench;
    memset(b->sent_length, 0, sizeof b->sent_length);
    for (uint64_t end = b->us + ms * 1000ULL; b->us < end;) {
        b->us += PASS_US;
        gyro_advance(&b->gyro);
        for (unsigned i = 0; i < TOF_COUNT; i++) tof_advance(&b->tof[i]);
        for (unsigned i = 0; i < BUS_COUNT; i++) i2c_finish((bus_t)i);
        rover_pass(&b->rover);
        if (b->us - b->fed > b->longest_unfed) b->longest_unfed = (unsigned)(b->us - b->fed);
    }
}
