# Вибір задачі за фактичними Ready-чергами

> Фактичний20261130-003646: S2 знову не почався, assert у vPortExitCritical. Стабільність не підтверджена. Основна прошивка збережена; додано [ізольований IRQ probe](mask-probe-20261130.md).

## Локалізація за 20261130-002054

Прошивка src-15edd1a09441, точний ELF SHA256 e410dcf3871594b260eef2c3963814b6771d49ed0976d0e0ee17c72cd35f3367. S2 не стартував. Діагностика:

```text
FATAL guard prior=4294902023 now=134237321
END_FATAL
```

Return PC0x08004c89 відповідає BL rtos_assert на0x08004c84 у vTaskSwitchContext. Попередні інструкції читають довжину вибраного Ready-list та порівнюють її з0. Отже спрацював стандартний assert listCURRENT_LIST_LENGTH > 0 у taskSELECT_HIGHEST_PRIORITY_TASK, а не наша окрема PRIMASK-перевірка. Це визначено точним ELF і гілкою assembly, а не вгадано за текстом FATAL.

prior0xffff0107 містить кешовану маску7 (за штатним скануванням бітів її найвищий пріоритет2), PRIMASK1 та сирі пріоритети PendSV/SysTick ff/ff. При перевірці обрана черга мала довжину0. SRAM/регістрів саме цього вибору немає: точний збережений selected-priority не отримано, походження неузгодженості кешу й черг не встановлене. Це не доказ дефекту vendor kernel чи моделі Wokwi.

Сирі логи/VCD, повний старий ELF/джерела, декодування й assembly — metrics/baseline-20261130-002054. END_FATAL у реальному CLI0.29.1 завершив тест кодом1, VCD збережено. Wall-clock тесту близько6,1с замість попереднього очікування90с; це не MCU latency benchmark.

## Зміна в src-b6c789797487

Application backend portGET_HIGHEST_PRIORITY тепер переглядає Ready-черги від4 до0 та обирає першу непорожню. Він читає фактичні лічильники через const volatile List_t, щоб selector і незалежний guard виконували свіжі читання. Черга та її власники обираються далі стандартними FreeRTOS макросами, round-robin не змінено.

Record/reset bitmap залишено для сумісності з kernel hook. Bitmap записується лише там, де це вже робить ядро; селектор не ремонтує його старим snapshot. У поточній single-core конфігурації з tickless idle0 інші runtime рішення ядра не потребують кешу highest Ready для вибору. Вартість прямого перегляду обмежена п'ятьма чергами; новий MCU час перемикання ще треба виміряти.

Кеш0 сам по собі тепер не означає відсутність задач. Якщо реально всі п'ять Ready-черг порожні, виконується та сама аварійна зупинка now=0xff00. Стандартний assert непорожньої обраної черги, незалежний guard вищих Ready-задач, PRIMASK guard і EXC_RETURN check залишені. Неправильний нижчий вибір не дозволено просто продовжити.

prior у FATAL — кешована маска, PRIMASK і SHPR3, а не джерело нового вибору. Generic assert продовжує передавати return PC; runner звіряє карту тільки з точним source ID/ELF hash. END_FATAL та раннє завершення невдалого тесту збережені.

Vendor FreeRTOS/ARM_CM0, device drivers, control src-f2cb7f731d7e, clock, UART IRQ1, SysTick/PendSV, task priorities, черги, стеки й linker limits незмінні. Першопричина появи неузгодженого кешу не оголошена встановленою; зміна усуває залежність вибору від цього кешу, а її стабільність у Wokwi ще перевіряється.

## Перевірка

Усі шість ARM-варіантів зібрано. Normal/tick100 Flash32756/32768 Б, RAM12288/12288 Б із незміненим MSP768 Б. Source IDs, BIN/HEX/ELF/map і assert-site maps звірено. Нового runtime high-water або Wokwi PASS ще немає.

Host selector пройшов31 непорожню фактичну Ready-множину ×32 можливі кешовані маски =992 комбінації, включно зі stale high bits, пропущеними вищими пріоритетами та кешем0. Для всіх32 кешів за реально порожніх Ready-черг підтверджено зупинку. Окремо перевірено незалежний guard вищої задачі, generic assert formatter і порядок END_FATAL.

Повний продукт зі справжнім POSIX FreeRTOS пройшов звичайний host-прогін та другий прогін із навмисною підміною справжнього kernel uxTopReadyPriority на0,16 і31 перед yield. Для доступу використано штатний debugger macro portREMOVE_STATIC_QUALIFIER лише в окремій host-збірці. Product sampling під час Flash, lid progress, PI mutex/binary, queue і starvation завершилися. Це перевірка функціональної логіки, не MCU timings/stacks і не заміна реального Wokwi-прогону.

Наступна перевірка: CheckS2, Smoke → повний S2. Потрібні END_REPORT, DONE, verify5, п'ять SAVE,6 задач, lid progress і нульові втрати UART. При будь-якому результаті зберігається загальний RESULTS_ZIP.
