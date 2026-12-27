/* Pins (free on the Discovery board; the motor and radio pins are those of prototype 01):
 *
 *   PC6  PB5   TIM3 CH1/CH2   left BTS7960   RPWM / LPWM   (forward / reverse)
 *   PB0  PB1   TIM3 CH3/CH4   right BTS7960  RPWM / LPWM
 *   PA2  PA3   USART2 TX/RX   radio bridge (ESP32), 115200
 *   PD8  PD9   USART3 TX/RX   Raspberry Pi (3.3 V UART), 115200
 *   PD1        input          enable line of both drivers, behind the emergency stop (5 V tolerant pin)
 *   PB8  PB7   I2C1 SCL/SDA   GY-87, 400 kHz, short wires on the deck
 *   PA8  PC9   I2C3 SCL/SDA   the five VL53L1X in the bumper, 100 kHz; a bus of their own, so trouble on the
 *                             long cable cannot take the gyro along
 *   PE7-11     open drain     XSHUT of the sensors at -45, -30, 0, 30, 45 degrees (2.8 V, never driven high)
 *   PE12 PE13  pulled up      floor switches (FC-51) under the right and left front corner: low is floor
 *   PE2,4,5,6  both ways      eyes 1, 3, 6 and 8 of the QTR-8RC in the middle; 1 is on the right
 *   PD2,3,6,7  both ways      its eyes 2, 4, 5 and 7
 *   PC1        ADC1 IN11      battery through a divider by five (4 x 10 k above, 10 k below)
 *   PD12-15    board LEDs     green link, orange autonomous, red stopped, blue Pi
 */
#include "board.h"

#include "floor.h"
#include "sensing.h"
#include "stm32f4xx_hal.h"

#define PWM_PERIOD 4200U                /* 84 MHz / 4200 = 20 kHz */
#define RX_SIZE 256U                    /* powers of two */
#define TX_SIZE 256U

typedef struct {
    USART_TypeDef *uart;
    volatile uint8_t  rx[RX_SIZE];
    volatile uint32_t rx_in;            /* written by the interrupt only */
    uint32_t          rx_out;
    uint8_t           tx[TX_SIZE];
    uint32_t          tx_in, tx_out;
} serial_t;

static serial_t serial[PORT_COUNT] = { [PORT_RADIO] = { .uart = USART2 }, [PORT_PI] = { .uart = USART3 } };

/* ------------------------------------------------------------------- motors */
static void motors_off_now(void)
{
    TIM3->CCR1 = TIM3->CCR2 = TIM3->CCR3 = TIM3->CCR4 = 0;
    TIM3->EGR = TIM_EGR_UG;             /* do not wait for the end of the PWM period */
}

/* Something is badly wrong: motors off, red LED on, and wait for the watchdog to restart us. During
 * start-up the watchdog is not running yet; then the board stays here with the motor pins held low. */
static void give_up(void)
{
    __disable_irq();
    motors_off_now();
    GPIOD->BSRR = GPIO_PIN_14;
    for (;;) { }
}

static void set_side(volatile uint32_t *forward, volatile uint32_t *reverse, int16_t speed)
{
    uint32_t duty = (uint32_t)(speed < 0 ? -speed : speed) * PWM_PERIOD / 1000U;
    if (speed >= 0) { *reverse = 0; *forward = duty; }
    else            { *forward = 0; *reverse = duty; }
}

void board_motors(int16_t left, int16_t right)
{
    set_side(&TIM3->CCR1, &TIM3->CCR2, left);
    set_side(&TIM3->CCR3, &TIM3->CCR4, right);
}

/* -------------------------------------------------------------------- setup */
static void check(HAL_StatusTypeDef status)
{
    if (status != HAL_OK) give_up();
}

static void pins(GPIO_TypeDef *port, uint32_t pin, uint32_t mode, uint32_t pull, uint32_t alternate)
{
    GPIO_InitTypeDef init = { .Pin = pin, .Mode = mode, .Pull = pull, .Speed = GPIO_SPEED_FREQ_LOW,
                              .Alternate = alternate };
    HAL_GPIO_Init(port, &init);
}

static void clock_init(void)
{
#ifndef EMULATED
    __HAL_RCC_PWR_CLK_ENABLE();
    __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);
    RCC_OscInitTypeDef osc = {
        .OscillatorType = RCC_OSCILLATORTYPE_HSE, .HSEState = RCC_HSE_ON,
        .PLL = { .PLLState = RCC_PLL_ON, .PLLSource = RCC_PLLSOURCE_HSE,
                 .PLLM = 8, .PLLN = 336, .PLLP = RCC_PLLP_DIV2, .PLLQ = 7 },
    };
    check(HAL_RCC_OscConfig(&osc));
    RCC_ClkInitTypeDef clk = {
        .ClockType = RCC_CLOCKTYPE_HCLK | RCC_CLOCKTYPE_SYSCLK | RCC_CLOCKTYPE_PCLK1 | RCC_CLOCKTYPE_PCLK2,
        .SYSCLKSource = RCC_SYSCLKSOURCE_PLLCLK, .AHBCLKDivider = RCC_SYSCLK_DIV1,
        .APB1CLKDivider = RCC_HCLK_DIV4, .APB2CLKDivider = RCC_HCLK_DIV2,
    };
    check(HAL_RCC_ClockConfig(&clk, FLASH_LATENCY_5));
    HAL_RCC_EnableCSS();                /* crystal fails while driving -> NMI -> motors off */
#else
    SystemCoreClock = 168000000U;
    HAL_InitTick(TICK_INT_PRIORITY);
#endif
}

static void motors_init(void)
{
    static TIM_HandleTypeDef timer = {
        .Instance = TIM3,
        .Init = { .Prescaler = 0, .CounterMode = TIM_COUNTERMODE_UP, .Period = PWM_PERIOD - 1U,
                  .ClockDivision = TIM_CLOCKDIVISION_DIV1, .AutoReloadPreload = TIM_AUTORELOAD_PRELOAD_ENABLE },
    };
    TIM_OC_InitTypeDef channel = { .OCMode = TIM_OCMODE_PWM1, .Pulse = 0, .OCPolarity = TIM_OCPOLARITY_HIGH,
                                   .OCFastMode = TIM_OCFAST_DISABLE };
    static const uint32_t channels[] = { TIM_CHANNEL_1, TIM_CHANNEL_2, TIM_CHANNEL_3, TIM_CHANNEL_4 };

    __HAL_RCC_TIM3_CLK_ENABLE();
    check(HAL_TIM_PWM_Init(&timer));
    for (unsigned i = 0; i < 4; i++) {
        check(HAL_TIM_PWM_ConfigChannel(&timer, &channel, channels[i]));
        check(HAL_TIM_PWM_Start(&timer, channels[i]));
    }
    /* the pins leave "output, low" only now that the timer drives them low too */
    pins(GPIOC, GPIO_PIN_6, GPIO_MODE_AF_PP, GPIO_PULLDOWN, GPIO_AF2_TIM3);
    pins(GPIOB, GPIO_PIN_0 | GPIO_PIN_1 | GPIO_PIN_5, GPIO_MODE_AF_PP, GPIO_PULLDOWN, GPIO_AF2_TIM3);
}

static void serial_init(serial_t *s, IRQn_Type irq)
{
    UART_HandleTypeDef uart = {
        .Instance = s->uart,
        .Init = { .BaudRate = 115200, .WordLength = UART_WORDLENGTH_8B, .StopBits = UART_STOPBITS_1,
                  .Parity = UART_PARITY_NONE, .Mode = UART_MODE_TX_RX, .HwFlowCtl = UART_HWCONTROL_NONE,
                  .OverSampling = UART_OVERSAMPLING_16 },
    };
    check(HAL_UART_Init(&uart));
    s->uart->CR1 |= USART_CR1_RXNEIE;
    HAL_NVIC_SetPriority(irq, 2, 0);
    HAL_NVIC_EnableIRQ(irq);
}

/* --------------------------------------------------------------------- I2C */
typedef struct { GPIO_TypeDef *port; uint32_t pin; } wire_t;

static const wire_t wire_scl[BUS_COUNT] = { [BUS_GYRO] = { GPIOB, GPIO_PIN_8 }, [BUS_TOF] = { GPIOA, GPIO_PIN_8 } };
static const wire_t wire_sda[BUS_COUNT] = { [BUS_GYRO] = { GPIOB, GPIO_PIN_7 }, [BUS_TOF] = { GPIOC, GPIO_PIN_9 } };
static I2C_HandleTypeDef i2c[BUS_COUNT] = {
    [BUS_GYRO] = { .Instance = I2C1, .Init = { .ClockSpeed = 400000, .DutyCycle = I2C_DUTYCYCLE_2 } },
    [BUS_TOF]  = { .Instance = I2C3, .Init = { .ClockSpeed = 100000, .DutyCycle = I2C_DUTYCYCLE_2 } },
};
static bool i2c_refused[BUS_COUNT];     /* the last transfer could not even be started */

static void half_clock(void) { for (volatile unsigned i = 0; i < 150; i++) { } }       /* 5 us or a little more */

/* A sensor that was interrupted in the middle of a byte holds SDA low and waits for the rest of its clocks.
 * Up to nine of them, by hand, make it let go; then a stop condition, and the peripheral starts afresh. */
void i2c_reset(bus_t bus)
{
    const wire_t scl = wire_scl[bus], sda = wire_sda[bus];
    I2C_HandleTypeDef *h = &i2c[bus];
    __HAL_I2C_DISABLE_IT(h, I2C_IT_EVT | I2C_IT_BUF | I2C_IT_ERR);
    __HAL_I2C_DISABLE(h);
    scl.port->BSRR = scl.pin;
    sda.port->BSRR = sda.pin;
    pins(scl.port, scl.pin, GPIO_MODE_OUTPUT_OD, GPIO_NOPULL, 0);
    pins(sda.port, sda.pin, GPIO_MODE_OUTPUT_OD, GPIO_NOPULL, 0);
    half_clock();
    for (unsigned i = 0; i < 9 && !(sda.port->IDR & sda.pin); i++) {
        scl.port->BSRR = scl.pin << 16;
        half_clock();
        scl.port->BSRR = scl.pin;
        half_clock();
    }
    scl.port->BSRR = scl.pin << 16;
    half_clock();
    sda.port->BSRR = sda.pin << 16;
    half_clock();
    scl.port->BSRR = scl.pin;
    half_clock();
    sda.port->BSRR = sda.pin;
    half_clock();
    /* The sensor boards have their own pull-ups; the pins stay without, or they would not be 5 V tolerant. */
    pins(scl.port, scl.pin, GPIO_MODE_AF_OD, GPIO_NOPULL, GPIO_AF4_I2C1);
    pins(sda.port, sda.pin, GPIO_MODE_AF_OD, GPIO_NOPULL, GPIO_AF4_I2C1);       /* AF4 is every I2C */
    __HAL_UNLOCK(h);
    h->State = HAL_I2C_STATE_RESET;
    h->Init.AddressingMode = I2C_ADDRESSINGMODE_7BIT;
    check(HAL_I2C_Init(h));
}

void i2c_begin(bus_t bus, uint8_t address, uint16_t reg, uint8_t reg_size, uint8_t *data, uint8_t length, bool write)
{
    I2C_HandleTypeDef *h = &i2c[bus];
    uint16_t size = reg_size == 2 ? I2C_MEMADD_SIZE_16BIT : I2C_MEMADD_SIZE_8BIT, to = (uint16_t)(address << 1);
    /* Asked first, because ST's functions would wait up to 25 ms for a bus that is held. */
    if (__HAL_I2C_GET_FLAG(h, I2C_FLAG_BUSY)) i2c_refused[bus] = true;
    else i2c_refused[bus] = (write ? HAL_I2C_Mem_Write_IT(h, to, reg, size, data, length)
                                   : HAL_I2C_Mem_Read_IT(h, to, reg, size, data, length)) != HAL_OK;
}

transfer_t i2c_state(bus_t bus)
{
    if (i2c_refused[bus]) return TRANSFER_FAILED;
    if (HAL_I2C_GetState(&i2c[bus]) != HAL_I2C_STATE_READY) return TRANSFER_BUSY;
    return HAL_I2C_GetError(&i2c[bus]) == HAL_I2C_ERROR_NONE ? TRANSFER_DONE : TRANSFER_FAILED;
}

void tof_power(unsigned index, bool on)
{
    uint32_t pin = (uint32_t)GPIO_PIN_7 << index;
    GPIOE->BSRR = on ? pin : pin << 16;
}

/* ------------------------------------------------------------------- floor */
static const struct { GPIO_TypeDef *port; uint8_t pin; } eye[EYES] = {
    { GPIOE, 2 }, { GPIOD, 2 }, { GPIOE, 4 }, { GPIOD, 3 }, { GPIOD, 6 }, { GPIOE, 5 }, { GPIOD, 7 }, { GPIOE, 6 },
};

void eyes_charge(bool on)
{
    for (unsigned i = 0; i < EYES; i++) {
        uint32_t shift = 2U * eye[i].pin;                               /* output or input, two bits for each pin */
        eye[i].port->BSRR = 1U << eye[i].pin;
        eye[i].port->MODER = (eye[i].port->MODER & ~(3U << shift)) | (on ? 1U << shift : 0U);
    }
}

uint8_t eyes_discharged(void)
{
    uint32_t e = GPIOE->IDR, d = GPIOD->IDR;                            /* all at the same moment, as nearly as it goes */
    unsigned low = 0;
    for (unsigned i = 0; i < EYES; i++) low |= (~(eye[i].port == GPIOE ? e : d) >> eye[i].pin & 1U) << i;
    return (uint8_t)low;
}

bool corner_floor(bool left) { return !(GPIOE->IDR & (left ? GPIO_PIN_13 : GPIO_PIN_12)); }

static void sensors_init(void)
{
    static const IRQn_Type irq[] = { I2C1_EV_IRQn, I2C1_ER_IRQn, I2C3_EV_IRQn, I2C3_ER_IRQn };
    __HAL_RCC_GPIOE_CLK_ENABLE();
    __HAL_RCC_I2C1_CLK_ENABLE();
    __HAL_RCC_I2C3_CLK_ENABLE();
    for (unsigned i = 0; i < TOF_COUNT; i++) tof_power(i, false);
    pins(GPIOE, GPIO_PIN_7 | GPIO_PIN_8 | GPIO_PIN_9 | GPIO_PIN_10 | GPIO_PIN_11, GPIO_MODE_OUTPUT_OD, GPIO_NOPULL, 0);
    for (unsigned i = 0; i < EYES; i++) pins(eye[i].port, 1U << eye[i].pin, GPIO_MODE_OUTPUT_PP, GPIO_NOPULL, 0);
    pins(GPIOE, GPIO_PIN_12 | GPIO_PIN_13, GPIO_MODE_INPUT, GPIO_PULLUP, 0);
    i2c_reset(BUS_GYRO);
    i2c_reset(BUS_TOF);
    for (unsigned i = 0; i < sizeof irq / sizeof *irq; i++) {
        HAL_NVIC_SetPriority(irq[i], 3, 0);     /* behind the serial ports: an I2C byte can wait, theirs cannot */
        HAL_NVIC_EnableIRQ(irq[i]);
    }
}

void I2C1_EV_IRQHandler(void) { HAL_I2C_EV_IRQHandler(&i2c[BUS_GYRO]); }
void I2C1_ER_IRQHandler(void) { HAL_I2C_ER_IRQHandler(&i2c[BUS_GYRO]); }
void I2C3_EV_IRQHandler(void) { HAL_I2C_EV_IRQHandler(&i2c[BUS_TOF]); }
void I2C3_ER_IRQHandler(void) { HAL_I2C_ER_IRQHandler(&i2c[BUS_TOF]); }

/* ----------------------------------------------------------------- battery
 * One conversion at a time, in turn the battery and the chip's internal 1.21 V. The Discovery's supply is not
 * exactly 3 V; ST measured the internal voltage at 3.3 V in the factory, and that says what the supply is now. */
#define CHANNEL_BATTERY   11U
#define CHANNEL_REFERENCE 17U
#define BATTERY_DIVIDER   5U
#define BATTERY_LEAST_MV  7000U         /* less cannot run a 3S pack's rover: the divider is not connected */

static uint32_t battery_raw, reference_raw;     /* means, times 64 */

static void battery_init(void)
{
    __HAL_RCC_ADC1_CLK_ENABLE();
    pins(GPIOC, GPIO_PIN_1, GPIO_MODE_ANALOG, GPIO_NOPULL, 0);
    ADC->CCR = ADC_CCR_TSVREFE | ADC_CCR_ADCPRE_0;              /* 84 MHz / 4 */
    ADC1->SMPR1 = 7U << ADC_SMPR1_SMP11_Pos | 7U << ADC_SMPR1_SMP17_Pos;        /* 480 clocks, 23 us */
    ADC1->SQR3 = CHANNEL_BATTERY;
    ADC1->CR2 = ADC_CR2_ADON;
}

static void battery_poll(void)
{
    static uint32_t last;
    if (HAL_GetTick() == last) return;
    last = HAL_GetTick();
    if (ADC1->SR & ADC_SR_EOC) {
        uint32_t *mean = ADC1->SQR3 == CHANNEL_BATTERY ? &battery_raw : &reference_raw, value = ADC1->DR;
        *mean = *mean ? *mean + value - *mean / 64U : value * 64U;
        ADC1->SQR3 = ADC1->SQR3 == CHANNEL_BATTERY ? CHANNEL_REFERENCE : CHANNEL_BATTERY;
    }
    ADC1->CR2 |= ADC_CR2_SWSTART;
}

uint16_t board_battery_mv(void)
{
#ifndef EMULATED
    if (reference_raw == 0) return 0;
    uint32_t factory = *(const uint16_t *)0x1FFF7A2AU;
    uint32_t supply_mv = 3300U * 64U * factory / reference_raw;
    uint32_t mv = battery_raw / 64U * supply_mv / 4095U * BATTERY_DIVIDER;
    return mv < BATTERY_LEAST_MV || mv > 20000U ? 0 : (uint16_t)mv;
#else
    return 0;
#endif
}

static void watchdog_init(void)
{
#ifndef EMULATED
    __HAL_DBGMCU_FREEZE_IWDG();         /* let a debugger stop the program without a restart */
    IWDG->KR = 0xCCCC;                  /* start; only a reset can stop it again */
    IWDG->KR = 0x5555;                  /* unlock the settings */
    IWDG->PR = 3;                       /* 32 kHz / 32 */
    IWDG->RLR = 100;                    /* 100 ms; 68 ms with the fastest oscillator the datasheet allows */
    while (IWDG->SR) { }                /* settings are taken over within a few oscillator cycles */
    IWDG->KR = 0xAAAA;
#endif
}

void board_init(void);
void board_init(void)
{
    HAL_Init();
    __HAL_RCC_GPIOA_CLK_ENABLE();
    __HAL_RCC_GPIOB_CLK_ENABLE();
    __HAL_RCC_GPIOC_CLK_ENABLE();
    __HAL_RCC_GPIOD_CLK_ENABLE();
    /* first of all, hold the motor inputs low */
    pins(GPIOC, GPIO_PIN_6, GPIO_MODE_OUTPUT_PP, GPIO_PULLDOWN, 0);
    pins(GPIOB, GPIO_PIN_0 | GPIO_PIN_1 | GPIO_PIN_5, GPIO_MODE_OUTPUT_PP, GPIO_PULLDOWN, 0);
    pins(GPIOD, GPIO_PIN_12 | GPIO_PIN_13 | GPIO_PIN_14 | GPIO_PIN_15, GPIO_MODE_OUTPUT_PP, GPIO_NOPULL, 0);
    /* No internal pull: with one, the pin would not be 5 V tolerant. The 10 k on the enable line pulls it
     * down, so a cut wire between button and line reads as "pressed". */
    pins(GPIOD, GPIO_PIN_1, GPIO_MODE_INPUT, GPIO_NOPULL, 0);

    clock_init();
    motors_init();

    __HAL_RCC_USART2_CLK_ENABLE();
    __HAL_RCC_USART3_CLK_ENABLE();
    /* pulled up: an unplugged cable is silence, not noise */
    pins(GPIOA, GPIO_PIN_2 | GPIO_PIN_3, GPIO_MODE_AF_PP, GPIO_PULLUP, GPIO_AF7_USART2);
    pins(GPIOD, GPIO_PIN_8 | GPIO_PIN_9, GPIO_MODE_AF_PP, GPIO_PULLUP, GPIO_AF7_USART3);
    serial_init(&serial[PORT_RADIO], USART2_IRQn);
    serial_init(&serial[PORT_PI], USART3_IRQn);
    sensors_init();
    battery_init();
    watchdog_init();
}

/* ------------------------------------------------------------- small things */
void _init(void) { }                    /* the startup code's C library call wants it; there is nothing to do */

uint32_t board_ms(void) { return HAL_GetTick(); }

/* The millisecond counter, and how far the timer behind it has counted down since. */
uint32_t board_us(void)
{
    uint32_t ms, left;
    do {
        ms = HAL_GetTick();
        left = SysTick->VAL;
    } while (ms != HAL_GetTick());
    return ms * 1000U + (SysTick->LOAD - left) / (SystemCoreClock / 1000000U);
}

void board_watchdog_feed(void) { IWDG->KR = 0xAAAA; }

bool board_emergency(void)
{
#ifndef EMULATED
    return (GPIOD->IDR & GPIO_PIN_1) == 0;
#else
    return false;
#endif
}

void board_leds(leds_t on)
{
    GPIOD->BSRR = (on.link       ? GPIO_PIN_12 : (uint32_t)GPIO_PIN_12 << 16) |
                  (on.autonomous ? GPIO_PIN_13 : (uint32_t)GPIO_PIN_13 << 16) |
                  (on.stopped    ? GPIO_PIN_14 : (uint32_t)GPIO_PIN_14 << 16) |
                  (on.pi         ? GPIO_PIN_15 : (uint32_t)GPIO_PIN_15 << 16);
}

/* ------------------------------------------------------------------- serial */
bool board_read(port_t port, uint8_t *byte)
{
    serial_t *s = &serial[port];
    if (s->rx_out == s->rx_in) return false;
    *byte = s->rx[s->rx_out % RX_SIZE];
    s->rx_out++;
    return true;
}

void board_write(port_t port, const char *text, unsigned length)
{
    serial_t *s = &serial[port];
    if (TX_SIZE - (s->tx_in - s->tx_out) < length) return;      /* still busy: skip this one, never wait */
    while (length--) s->tx[s->tx_in++ % TX_SIZE] = (uint8_t)*text++;
}

void board_poll(void)
{
    battery_poll();
    for (unsigned i = 0; i < PORT_COUNT; i++) {
        serial_t *s = &serial[i];
        if (s->tx_out != s->tx_in && (s->uart->SR & USART_SR_TXE)) s->uart->DR = s->tx[s->tx_out++ % TX_SIZE];
    }
}

/* Reading SR and then DR also clears the error flags, so an overrun or a noise burst from the motors costs
 * one line and cannot leave the receiver stopped. */
static void receive(serial_t *s)
{
    uint32_t status = s->uart->SR;
    if (!(status & (USART_SR_RXNE | USART_SR_ORE | USART_SR_FE | USART_SR_NE))) return;
    uint8_t byte = (uint8_t)s->uart->DR;
    if (status & (USART_SR_ORE | USART_SR_FE | USART_SR_NE)) byte = 0;
    s->rx[s->rx_in % RX_SIZE] = byte;
    s->rx_in++;
}

void USART2_IRQHandler(void) { receive(&serial[PORT_RADIO]); }
void USART3_IRQHandler(void) { receive(&serial[PORT_PI]); }
void SysTick_Handler(void) { HAL_IncTick(); }

void NMI_Handler(void) { give_up(); }
void HardFault_Handler(void) { give_up(); }
void MemManage_Handler(void) { give_up(); }
void BusFault_Handler(void) { give_up(); }
void UsageFault_Handler(void) { give_up(); }
