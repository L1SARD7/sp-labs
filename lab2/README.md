# Реєстратор умов транспортування · ЛР №2

Лабораторна робота з системного програмування вбудованих систем. Один стенд Wokwi на NUCLEO-C031C6 опитує MPU-6050 і термістор, контролює кришку та перевіряє запис у SPI NOR flash. На старті та за командою `t` працює самоперевірка. Команда `n` повторює експеримент з NACK.

## Запуск у VS Code

1. Розпакуйте архів. У VS Code відкрийте папку `LR2_STM32_Wokwi`, у якій поруч лежать `wokwi.toml` та `diagram.json`.
2. Натисніть **F1 → Wokwi: Start Simulator**. Готові `build/firmware.hex`, `build/firmware.elf` та `chips/w25q64.chip.wasm` уже в архіві.
3. Перевірте `rev=2` у рядку `BOOT`. Дочекайтеся рядків `SELFTEST` і `ANOMALY` у **Wokwi Terminal**. Клацніть на платку термістора, встановіть 40 °C і дочекайтеся `SAMPLE` з `temp_c10` близько 400. `adc` має зменшитися відносно значення за 25 °C.
4. Клацніть на маленький сірий повзунок під синьою платкою термістора ліворуч від Nucleo. Праве положення дає `state=OPEN` і вмикає LD4 на Nucleo. Ліве дає `state=CLOSED`.
5. Зупиніть сеанс **сірим квадратом**. У корені має з’явитися `lr2-stand.vcd`. Збережіть його як `docs/captures/lr2-i2c-mpu-spi-flash-uart-adc.vcd` до наступного запуску. [Запис VCD у Wokwi](https://docs.wokwi.com/vscode/project-config#logic-analyzer-vcd-export)

Збірка для Wokwi використовує програмний I²C на PB8/PB9. `I2C transport=GPIO idle=OK` означає, що обидві лінії відпущені й шина доступна. `idle=TIMEOUT` вказує, що SCL залишився LOW, а `idle=BUS` — що SDA утримується LOW після відновлення.

Рядки `SELFTEST`, `ANOMALY`, `LID` та `SAMPLE` містять пари `ключ=значення`. `temp_c10=250` означає 25,0 °C, `norm_mg=1000` — 1 g. Очікувана відповідь на запит до вільної адреси `0x69` — `actual=NACK`. На першому Start з чистою моделлю flash очікується `wrote=1`. Повторний тест у тому самому сеансі перевіряє раніше записаний шаблон і повертає `wrote=0`.

Інструкція для [записів і PulseView](docs/captures/analysis.md), [перелік скріншотів і план відео](docs/lab2-video.md), [звіт](docs/lab2-report.md).

## Збірка і тести

```sh
make toolchain
make build
make test
make coverage
```

`make build-local` використовує встановлений `arm-none-eabi-gcc`. Для експерименту з апаратним I²C1 на фізичній платі передайте `EXTRA_CPPFLAGS=-DLAB2_USE_HAL_I2C=1` після `make clean`. `make test` потребує gcc, make і Python 3 на хості. `make coverage` додає gcov. `make -C chips WASI_CC=/path/to/wasi-sdk/bin/clang` перебудовує модель flash із WASI SDK 24.0. Докладніше про [архітектуру та версії компонентів](docs/architecture.md).

## Підготовка до здачі

Фактичний VCD, текстове декодування, виміри і тест-вектор збережені в `docs/captures/`. Команда `make test-trace VECTOR=docs/captures/mpu-vector.txt` перевіряє перерахунок байтів MPU з цього запису.

У репозиторії ЛР №1 створіть гілку `lab-2` від `main` і перенесіть проєкт та докази. Відкрийте pull request `lab-2 → main`. Для окремих виправлень додайте до журналу URL відповідних комітів. Після перевірок позначте фінальний коміт ЛР №2 тегом `lab2` і відправте тег у віддалений репозиторій. До роботи додайте відео тривалістю 2–3 хвилини з власним поясненням.
