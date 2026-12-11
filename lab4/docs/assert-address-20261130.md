# Адреса загального assert у первинному запуску

> За20261130-002054 реальна адреса визначила assert непорожньої обраної Ready-черги у vTaskSwitchContext. END_FATAL та VCD export підтверджені фактично. [Новий вибір задачі](ready-list-20261130.md). Нижче описано попередню діагностичну збірку.

## Фактичний результат 20261130-000734

RTOS **src-cd9041a15d14**: Smoke пройшов із8 командами, RX59 Б, SAVE1/verify1, усіма6 задачами й нульовими RX drop/ORE. S2 не почався: після фізичного вводу s2, ще до CMD received і RUN S2, отримано FATAL assert. Код виходу42. Зміна UART priority1 не усунула нестабільність. Місце цього загального assert з такого рядка встановити неможливо. Це не те саме повідомлення, що попередній FATAL ready; переносити висновок між ними без доказу не можна.

Сирі UART/VCD/CLI/metadata й точний старий ELF збережено в metrics/checks2-20261130-000734. Обидва тести збігаються з manifest за SHA256. Завершеного нового S2 немає. Оцінка загального стану роботи приблизна; наявність коду й стенда не означає виконані вимоги.

## Поточне діагностичне оновлення src-15edd1a09441

Загальний configASSERT зупиняє виконання через той самий handler. Handler позначено noinline, щоб LTO зберіг справжній LR місця виклику; __builtin_return_address(0) передається в наявний аварійний formatter. Його буфер не збільшено, heap не використовується. Локальна ARM assembly починається з mov r0,lr перед збереженням кадру та викликом formatter. Vendor FreeRTOS/ARM_CM0 не змінені.

```text
FATAL guard prior=<uint32> now=<uint32>
END_FATAL
```

Якщо now містить адресу Flash0x08000000…0x08007fff, це загальний assert і now — Thumb return PC. Скрипт знаходить site у відповідному assert-sites.json лише за збігу source ID та SHA256 ELF. JSON містить raw return PC, адресу BL, функцію та source:line. Під час аналізу перевіряється точний ELF і assembly; спільна гілка оптимізованого коду може вимагати додаткового розгляду, тому адреса не автоматично доводить першопричину.

Для now<=65535 збережено формат Ready bitmap/обраного пріоритету. prior в обох випадках — останнє спостереження селектора, не нове читання всієї системи в момент загального assert. Інше велике now позначається unresolved і не видається за декодований bitmap. Старий формат FATAL ready сумісний із новим runner.

Усі перевірки Ready-list, PRIMASK і порожнього bitmap залишені. Task priorities, UART IRQ1, SysTick/PendSV, clock, черги, стеки, linker limits і контрольна прошивка src-f2cb7f731d7e не змінені.

## Завершення аварійного тесту

У normal FreeRTOS тестах runner передає --fail-text END_FATAL. Маркер надсилається після повного діагностичного рядка. Це дає CLI завершити невдалий тест після передачі даних замість90с безкорисного очікування. Очікувані stack-fault/stack-unchecked/heap-fault досліди виключені з цього early-exit правила, щоб сценарій міг підтвердити очікувану відмову.

Параметр задокументовано в [Wokwi CLI Usage](https://docs.wokwi.com/wokwi-ci/cli-usage). У [історії Wokwi CLI](https://github.com/wokwi/wokwi-cli/activity) перед релізом0.29.1 є виправлення збереження VCD при fail-text. Фактичний новий Wokwi-прогін із цим marker ще потрібний; host mock не перевіряє саму хмарну реалізацію експорту.

## Що перевірено

Шість ARM-варіантів зібрано; normal/tick100 Flash32756/32768 Б, RAM12288/12288 Б із незміненим MSP768 Б. assert-sites.json сформовано з точного ELF для кожного варіанта (17…24 call sites). BIN/HEX/ELF/map, source IDs і хеші карт звірено. Baseline control/reference, vendor і device sources незмінні від попереднього пакета.

Host продуктова перевірка зі справжнім POSIX FreeRTOS, snapshot, RX/TC/clock, timer setup, Ready-guard, generic assert formatter, PI, queue і starvation пройшли. Вісім mock-випадків runner перевірили legacy FATAL capture, API failure, старий/new Ready format, generic assert у Smoke/S2, unresolved word і відмову підставляти site зі stale ELF hash; первинний FAIL, конфігурація та ZIP збережені. Це не Wokwi PASS і не доказ виправлення збою.

Наступний діагностичний запуск — тільки baseline-s2. Якщо він завершиться FATAL, потрібний загальний RESULTS_ZIP з адресою. Якщо завершиться нормально, потрібні END_REPORT/DONE/verify5/tasks і подальші основні та стрес-прогони перед оформленням роботи.
