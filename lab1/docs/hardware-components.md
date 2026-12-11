# Компоненти і підключення

## Розводка NUCLEO-C031C6

| Вузол | На STM32C031C6 | Сигнал і режим |
| --- | --- | --- |
| MPU-6050 | PB8, PB9 (AF6) | I²C1 SCL і SDA, open-drain, Standard Mode 100 кГц. Обидві лінії підтягнуто до 3,3 В через 4,7 кОм. |
| Потенціометр | PA0 | ADC1_IN0, 12 біт. SIG → PA0, VCC → 3V3, GND → GND. Шкала сирих кодів 0–4095 для 0–VDDA. |
| Кнопка | PA1 | GPIO input pull-up. Замикає PA1 на GND. Відпущено — 1, натиснуто — 0. |
| LD4 | PA5 | Вбудований світлодіод, GPIO output push-pull, активна 1. |
| UART | PA2, PA3 (AF1) | USART2, 115200 8N1. PA2 TX → RX монітора, PA3 RX ← TX монітора. |
| Логічний аналізатор | PB8, PB9, PA2 | D0 = SCL, D1 = SDA, D2 = UART TX. Спільна земля. |

Призначення пінів наведено в [ST DS13867 rev. 4, таблиці 12–15](https://www.st.com/resource/en/datasheet/stm32c031g6.pdf). Режими й регістри описано в [ST RM0490](https://www.st.com/resource/en/reference_manual/dm00781702.pdf). Розводка плати — [ST UM2953](https://www.st.com/resource/en/user_manual/um2953-stm32-nucleo64-board-mb1717-stmicroelectronics.pdf).

## Датчики і вхідні компоненти

| Компонент | Живлення та споживання | Ідентифікація та вимірювання |
| --- | --- | --- |
| TDK InvenSense MPU-6050 | VDD мікросхеми 2,375–3,46 В. Для акселерометра й гіроскопа без DMP типовий струм VDD 3,8 мА. У Wokwi підключено 3,3 В, GND і AD0 на GND. Для реального модуля також беруть до уваги стабілізатор і резистори підтягування. [TDK PS-MPU-6000A-00, с. 14, 21–22](https://product.tdk.com/system/files/dam/doc/product/sensor/mortion-inertial/imu/data_sheet/mpu-6000-datasheet1.pdf) | 0x68 або 0x69 залежно від AD0. Стандартна швидкість у проєкті 100 кГц. **WHO_AM_I (0x75)** за замовчуванням 0x68. Для вимірювань у наступній ЛР потрібні **PWR_MGMT_1 (0x6B)** і **ACCEL_XOUT_H (0x3B)** та наступні байти. [TDK RM-MPU-6000A-00, с. 29, 40, 45](https://invensense.tdk.com/wp-content/uploads/2015/02/MPU-6000-Register-Map.pdf) |
| Потенціометр 10 кОм, умовний аналог Bourns 3386P-1-103LF | Пасивний дільник. При 3,3 В на доріжці 10 кОм струм близько 0,33 мА без урахування навантаження входу. [Bourns 3386, Specifications](https://bourns.com/products/trimpot-trimming-potentiometers/details/trimpot-trimming-potentiometers-single-turn-/3386) | Канал вибирається через ADC_CHSELR, код доступний в ADC_DR. Модель Wokwi дає керований аналоговий сигнал. [Wokwi Potentiometer](https://docs.wokwi.com/parts/wokwi-potentiometer) |
| Кнопка 12×12 мм, умовний аналог Omron B3F | Пасивний контакт. Струм з'являється при замиканні через підтягування GPIO. Для моделі потрібна спільна земля. [Omron B3F, Data Sheet](https://components.omron.com/eu-en/products/switches/B3F) | При натисканні контакти замикаються. Стан читається через GPIOA_IDR. Дребезг фільтрується програмно протягом 30 мс. [Wokwi Pushbutton](https://docs.wokwi.com/parts/wokwi-pushbutton) |
| Vishay NTCLE100E3103JB0, датчик для наступної роботи | Пасивний NTC на 10 кОм при 25 °C. У дільнику з 10 кОм за 25 °C струм близько 0,165 мА при 3,3 В. [Vishay NTCLE100E3, с. 2](https://www.vishay.com/docs/29049/ntcle100.pdf) | 3V3 → 10 кОм → PA0 → NTC → GND. Код ADC переводиться в опір, далі в температуру за таблицею виробника або каліброваною кривою. [Vishay NTCLE100E3](https://www.vishay.com/docs/29049/ntcle100.pdf) |
| Littelfuse 59140-010, датчик для наступної роботи | Пасивний нормально розімкнений контакт. Зовнішнього живлення для геркона не потрібно. [Littelfuse 59140, с. 1–2](https://www.littelfuse.com/assetdocs/littelfuse-reed-sensors-59140-datasheet?assetguid=d7192df8-e5c4-47cd-8950-059adf7392c9) | Підключається між PA1 і GND. Магніт біля контакту замикає його. Після відкривання кришки контакт розмикається і PA1 переходить у 1. У першій лабораторній контакт перевіряється кнопкою. |
