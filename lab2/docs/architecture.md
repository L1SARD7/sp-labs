# Архітектура прошивки

```mermaid
flowchart TD
  CORE["Core · запуск і головний цикл"] --> APP["App · самоперевірка, опитування, кришка"]
  CORE --> BOARD["Platform · плата і периферія"]
  APP --> DEV["Devices · MPU-6050, NTC, W25Q64"]
  APP --> IO["Contracts · I²C, SPI, час, UART і GPIO"]
  DEV --> IO
  BOARD --> IO
  BOARD --> HAL["Drivers · STM32 HAL / CMSIS"]
```

`Core` отримує від плати `LabIo` і викликає `lab2_init()` та `lab2_step()`. `App` керує сценарієм роботи, розбирає команди і форматує UART. Драйвери `Devices` отримують інтерфейси з `Contracts`, тому їх можна виконувати на хості із заміненими шинами. `Platform` реалізує контракти на пінах і периферії STM32. Wokwi використовує `i2c_gpio.c` для програмного I²C на PB8/PB9. Платформений заголовок `board_stm32.h` містить прив’язку сигналів до пінів.

`tools/check_layers.py` перевіряє `#include` для Contracts, Devices та App. Правила дозволяють App залежати від Devices і Contracts, Devices — від Contracts, а Contracts — від стандартних заголовків. `make test` запускає цю перевірку перед хостовими тестами. На GitHub Actions для PR у `main` передбачено `make toolchain`, `make build`, `make test` і `make coverage`.

| Модуль HAL | Застосування |
| --- | --- |
| RCC, FLASH | HSI48, подільники, увімкнення периферії та Flash latency |
| CORTEX | SysTick і пріоритети |
| GPIO | Альтернативні функції, PA1, PA4, PA5, CS# і резервний I²C |
| I2C, I2CEx | Апаратний обмін MPU-6050 і аналоговий фільтр у профілі фізичної плати |
| ADC, ADCEx | ADC1 та підтримка його API |
| SPI | SPI1 для флеш-пам’яті |
| UART, UARTEx | USART2 |
| DMA | Залежність реалізації HAL. Прикладний код використовує опитування. |

Вендорські STM32C0 HAL 1.4.0, STM32C0 CMSIS Device 1.3.0 і CMSIS Core 5.9.0 зафіксовано в репозиторії. Заголовок Wokwi Chips API взято з `wokwi/inverter-chip` на ревізії `ff72418`, ліцензія лежить у `chips/LICENSE.Wokwi`. Готовий WASM зібрано з WASI SDK 24.0. Див. [залежності STM32](../firmware/Drivers/README.md) та [API SPI-пристрою](https://docs.wokwi.com/chips-api/spi).

Модель flash відтворює п’ять команд для роботи з контрольними чотирма байтами за адресою 0x7FF000. Стан пам’яті живе в сеансі симуляції. У прошивці пробний запис виконується лише в чисті байти FF. У разі стороннього вмісту повертається `VERIFY`, стирання секторів не виконується.
