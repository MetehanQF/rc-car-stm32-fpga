/* Pins (free on the Discovery board; the motor and radio pins are those of prototype 01):
 *
 *   PC6  PB5   TIM3 CH1/CH2   left BTS7960   RPWM / LPWM   (forward / reverse)
 *   PB0  PB1   TIM3 CH3/CH4   right BTS7960  RPWM / LPWM
 *   PA2  PA3   USART2 TX/RX   radio bridge (ESP32), 115200
 *   PD8  PD9   USART3 TX/RX   Raspberry Pi (3.3 V UART), 115200
 *   PD1        input          enable line of both drivers, behind the emergency stop (5 V tolerant pin)
 *   PD12-15    board LEDs     green link, orange autonomous, red stopped, blue Pi
 */
#include "board.h"

#include "stm32f4xx_hal.h"

#define PWM_PERIOD 4200U                /* 84 MHz / 4200 = 20 kHz */
#define RX_SIZE 256U                    /* powers of two */
#define TX_SIZE 128U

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
    watchdog_init();
}

/* ------------------------------------------------------------- small things */
void _init(void) { }                    /* the startup code's C library call wants it; there is nothing to do */

uint32_t board_ms(void) { return HAL_GetTick(); }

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

void board_poll_transmit(void)
{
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
