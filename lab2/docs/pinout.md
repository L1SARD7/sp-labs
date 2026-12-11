# Pinout і підключення NUCLEO-C031C6

| Пристрій і сигнал | STM32C031C6 | Arduino / роз’єм | ST morpho | Налаштування |
| --- | --- | --- | --- | --- |
| MPU-6050 SCL | PB8 | D15 / CN5.10 | CN10.3 | GPIO SCL у Wokwi або I²C1_SCL AF6 у збірці HAL, 4,7 кОм до 3V3 |
| MPU-6050 SDA | PB9 | D14 / CN5.9 | CN10.5 | GPIO SDA у Wokwi або I²C1_SDA AF6 у збірці HAL, 4,7 кОм до 3V3 |
| NTC OUT | PA0 | A0 / CN8.1 | CN7.28 | ADC1_IN0, analog, 12 біт |
| Контакт кришки | PA1 | A1 / CN8.2 | CN7.30 | GPIO input pull-up, земля за закритої кришки |
| ADC_MARK | PA4 | A2 / CN8.3 | CN7.32 | GPIO push-pull, імпульс на час викликів АЦП |
| LED LD4 | PA5 | D13 / CN5.6 | CN10.9 | GPIO push-pull, активна 1 |
| TX до монітора | PA2 | ST-LINK VCP TX | CN7.37 | USART2_TX AF1 |
| RX від монітора | PA3 | ST-LINK VCP RX | CN10.10 | USART2_RX AF1 |
| Flash CS# | PB0 | D10 / CN5.3 | CN10.15 | GPIO push-pull, активний 0 |
| Flash CLK | PB3 | D3 / CN9.4 | CN10.31 | SPI1_SCK AF0 |
| Flash DO | PB4 | D5 / CN9.6 | CN10.27 | SPI1_MISO AF0 |
| Flash DI | PB5 | D6 / CN9.7 | CN10.25 | SPI1_MOSI AF0 |
| Живлення | 3V3 | CN6.4 | CN7.16 | Спільні 3,3 В |
| Земля | GND | CN6.6 | CN7.20 | Спільна цифрова земля |

Джерела для рядків схеми — [UM2953, рис. 7 та табл. 11, VCP §6.8, LD4 §6.9](https://www.st.com/resource/en/user_manual/um2953-stm32-nucleo64-board-mb1717-stmicroelectronics.pdf), [DS13867, табл. 12–15](https://www.st.com/resource/en/datasheet/stm32c031g6.pdf), [RM0490, розділи RCC, GPIO, ADC, SPI, I²C та USART](https://www.st.com/resource/en/reference_manual/dm00781702.pdf). Для VCP штатні перемички SB27 і SB32. На Wokwi ті самі PA2 та PA3 явно зведені до Serial Monitor через `$serialMonitor:RX` і `$serialMonitor:TX`.

## Монтаж

1. Під’єднати MPU-6050 до 3V3 і GND. З’єднати AD0 із землею для 7-бітної адреси 0x68. Підключити PB8 до SCL і PB9 до SDA. По одному резистору 4,7 кОм від кожної лінії до 3V3. На фізичному модулі врахувати встановлені підтягування, які в паралелі зменшують опір.
2. Під’єднати NTC-модуль Wokwi до 3V3, GND і PA0 (OUT). Фізичний еквівалент — 3V3 → 10 кОм → PA0 → NTC → GND.
3. З’єднати геркон між PA1 і GND. У схемі Wokwi середня клема перемикача йде на PA1, ліва — на GND. У лівому положенні контакт замкнений. Внутрішній pull-up зчитує розімкнений контакт як логічну 1.
4. З’єднати DI, DO, CLK та CS# флеш-пам’яті відповідно з PB5, PB4, PB3 та PB0. VCC, WP# і HOLD# під’єднати до 3V3, GND — до спільної землі. Для фізичної мікросхеми додати біля VCC розв’язувальні 100 нФ і підтягнути CS# до 3V3 через 10 кОм для визначеного рівня під час reset.
5. Під’єднати аналізатор за таблицею в [analysis.md](captures/analysis.md) та з’єднати його GND зі спільною землею. `diagram.json` уже має ці з’єднання.

## Тактування і вибір пінів

| Периферія | Встановлені параметри | Розрахунковий орієнтир |
| --- | --- | --- |
| HSI, AHB, APB1 | HSI48, подільники /1 | 48 МГц |
| I²C через GPIO | PB8 і PB9 перемикаються між виходом LOW та входом з pull-up, затримки від SysTick | По 6 мкс для LOW і HIGH. Верхня оцінка 83,3 кГц до врахування виконання інструкцій. |
| I²C1 (профіль HAL) | PCLK1, `TIMINGR=0x20303E5D`, аналоговий фільтр, Standard Mode | PRESC=2, SCLL=93, SCLH=62. 62,5 нс на такт подільника, 9,8125 мкс на цикл до врахування синхронізації та фронтів, ціль близько 100 кГц. |
| SPI1 | 48 МГц /128, 8 біт, CPOL=0, CPHA=0, MSB | 375 кГц, 2,667 мкс на такт, 21,33 мкс на 8 тактів. Пауза між байтами залежить від викликів HAL. |
| USART2 | PCLK1 /1, 115200 8N1, oversampling 16, BRR≈417 | ≈115108 біт/с, 8,69 мкс на біт, 86,9 мкс на 10-бітний кадр. |
| ADC1 | PCLK /4, 39,5 такта вибірки і 12,5 такта перетворення | 12 МГц, 4,33 мкс для 52 тактів. Періодична вибірка в застосунку приблизно кожну секунду. |

- SPI1 на PA5/PA6/PA7 потребував би PA5 для SCK. У поточній схемі PA5 показує стан кришки через LD4, тому під SPI виділено PB3/PB4/PB5, а PB0 утримує CS# протягом усієї команди.
- I²C1 на PB6/PB7 зайняв би штатну пару D1/D0 для USART1 на Arduino-роз’ємі. PB8/PB9 виведено як D15/SCL і D14/SDA, а консоль USART2 працює через PA2/PA3.
- Для Wokwi контролер формує START, такти, ACK/NACK і STOP через GPIO. Вихідний регістр має LOW, у режимі входу підтягування формує HIGH. Шина працює в межах Standard Mode MPU-6050. Вимір частоти в Wokwi виконується на записі SCL.

## Бюджет живлення 3V3

| Навантаження | Оцінка струму |
| --- | --- |
| MPU-6050 і запас на модуль | 5 мА (типовий струм VDD чипа 3,8 мА для акселерометра і гіроскопа) |
| W25Q64JV | 30 мА розрахункового резерву на читання і програмування |
| Обидва підтягування I²C | ≤1,41 мА при двох LOW, 2 × 3,3 В / 4,7 кОм |
| Дільник NTC | 0,165 мА за 25 °C, верхня межа 0,33 мА |
| Геркон і підтягування CS# | ≤0,50 мА сумарно за LOW |
| Додане навантаження компонентів | Менше 38 мА розрахунково, закладено 40 мА |

3V3 і земля спільні. UM2953 §6.5.2 вказує U6 LDL112PV33R та межу 500 мА для сумарного споживання плати й зовнішньої частини за описаної там конфігурації. Сама плата теж споживає струм. Для цього стенда виділено 40 мА розрахункового бюджету периферії.

- [TDK PS-MPU-6000A-00, електричні параметри](https://product.tdk.com/system/files/dam/doc/product/sensor/mortion-inertial/imu/data_sheet/mpu-6000-datasheet1.pdf)
- [InvenSense RM-MPU-6000A-00, карта регістрів](https://www.olimex.com/Products/Modules/Sensors/MOD-MPU6050/resources/RM-MPU-60xxA_rev_4.pdf)
- [Vishay NTCLE100E3, 10 кОм і B25/85=3977 K](https://www.vishay.com/docs/29049/ntcle100.pdf)
- [Littelfuse 59140, конфігурації контакту](https://www.littelfuse.com/assetdocs/littelfuse-reed-sensors-59140-datasheet?assetguid=d7192df8-e5c4-47cd-8950-059adf7392c9)
- [Winbond W25Q64JV Rev. K, команди та електричні параметри](https://media.digikey.com/pdf/Data%20Sheets/Winbond%20PDFs/W25Q64JV_RevK_3-10-21.pdf)
