# Статичний бюджет поточних builds

RTOS **src-09884a344112**, control **src-d7e9e9ef0d87**. Фактичні ELF/bin, не runtime.

| Показник, Б | Control | FreeRTOS | Різниця |
|---|---:|---:|---:|
| Flash |23056|32032|+8976|
| data |88|100|+12|
| bss |4276|11328|+7052|
| RAM із MSP резервом |7440|12200|+4760|
| Нерозподілена RAM |4848|88|-4760|

Стеки штатних задач — 4224 Б усередині bss: event 640, sensor 832, cmd 1216, storage 832, uart_tx 320, IDLE 384. Попередній кандидат резервував 4672 Б. TX payload pool 960 Б також усередині bss; черги містять індекси загальним обсягом 3 Б. MSP 768 Б окремо, у control MSP 3072 Б. Резерви задач зменшено після винесення тимчасових TX frames зі стеків; достатність потребує нових фактичних HWM у Wokwi. MSP не зменшувався.

Normal/tick100 Flash 32032 Б; os-tests 24768; stack-fault 19836; stack-unchecked 19720; heap-fault 25152. Усі builds вкладаються у 32768 Б Flash і 12288 Б RAM, включно з MSP. Секції та SHA256: build/memory.json, build/variants.json. Runtime числа старих builds не приписуються поточному source ID.

Фактичні HWM Smoke/S2 20261130-111026: uart_tx 136 Б вільно, storage 248 Б, event 272 Б, sensor 344 Б, cmd 532 Б, IDLE 304 Б; MSP використав 408/768 Б. Це не найгірший гарантований запас для S3 та стресів.

Резерви та статичні розміри SPI deadline кандидата не змінилися. Наведені HWM отримані на старому src-4878351b6358; src-09884a344112 уже має Wokwi checks3 від20261130-143407: task HWM вільно uart_tx136, storage248, event224, sensor344, cmd532, IDLE304Б; MSP408/768Б.
