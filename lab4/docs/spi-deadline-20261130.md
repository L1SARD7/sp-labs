# SPI timeout після витіснення

## Що виміряно

Короткий capture 20261130-132629 відповідає точному src-4878351b6358: BIN/HEX/ELF, scenario і diagram hashes збігаються, CLI exit=0. Він відтворив ті самі п'ять SAVE OK і шостий TIMEOUT, що повний S3. Усі MOSI opcodes та довжини пакетів до відмови правильні.

Після коміту шостого знімка readback передав два повні пакети читання. Третій CS LOW: 9467429.975 мкс, передано лише opcode 0x03, clock закінчився 9467460.175 мкс. Storage-selected LOW 9467976.55, HIGH 9484911.75 — проміжок 16935.2 мкс; CS піднявся 9484928.75. Жодного адресного байта в цьому пакеті немає. Цей GPIO означає вибрану задачу, а не чистий CPU час: ISR можуть працювати за HIGH.

Офлайн реконструкція за незміненою NOR-моделлю та повними MOSI пакетами дала валідні банки generation=5 і generation=6 із правильними commit/CRC. Усі 179 повних read packets до збою збігаються з реконструйованими MISO. Отже, VCD локалізує першу відмову на readback, після запису шостого commit. Це реконструкція моделі з wire data, не доступ до фізичної Flash. Дані: metrics/spi-20261130-132629.

## Зміна й перевірка причинного механізму

Старий цикл спочатку читав SR, а потім HAL_GetTick для timeout. Витіснення між ними дозволяє завершити byte, але після повернення код ще використовує попередній not-ready і повертає TIMEOUT. VCD не показує PC або внутрішній SR snapshot; точне це вікно додатково відтворено на production C register model. Новий тест спочатку отримує not-ready, потім під час clock read завершує byte й пересуває час на 25 мс. Старий точний C не проходить цей тест.

Новий spi_poll8 читає elapsed до volatile SR на кожній ітерації. Готовність і помилки перевіряються за пізнішим станом; якщо периферія ще не готова, реальний timeout залишається. Однаковий C adapter застосовано до RTOS і поточного control. Vendor/Devices/Contracts та original Lab3 reference не змінені. SPI15мс, NOR600мс, CS framing і 8-bit DR accesses збережені.

Кандидати: RTOS src-09884a344112, control src-d7e9e9ef0d87. Повний host suite PASS. Усі шість RTOS builds і control зібрані. ELF audit розв'язує адресу uwTick та SPI SR і підтверджує clock-before-SR у всіх семи images; старий ELF це правило не проходить. IRQ/vector/guard audit також PASS. Flash normal32032 Б, RAM із MSP12200 Б, залишок88 Б. Докази: metrics/spi-deadline-host-20261130. Це host/static результати, не Wokwi PASS.

## Наступна перевірка

Run-LR4.ps1 -Case checks3: Smoke, S2, S3. Очікується source ID src-09884a344112, 35 успішних S3 SAVE й verify generation=35. Фактичного Wokwi результату нового кандидата ще немає. RX losses, MPU missed та command latency під S3 залишаються окремими performance цілями; це виправлення не заявляє їх виконаними.

## Фактичне підтвердження 20261130-143407

src-09884a344112 завершив Smoke, S2 та S3 у Wokwi без жодного SAVE TIMEOUT. У S335/35 SAVE OK, verify generation35. Новий polling order підтверджений саме цим capture; попередні failure/reference data збережені. Script post-check помилково читав перший проміжний report46с; виправлений validator прийняв фінальний60с block на тих самих raw bytes і зберіг негативні перевірки. Повтор прошивки для цього виправлення parser не потрібний. RX/MPU/command performance цілі S3 лишаються невиконаними. Дані: metrics/checks3-20261130-143407.
