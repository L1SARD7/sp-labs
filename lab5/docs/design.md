# Організація виконання

Штатна прошивка використовує QP/C8.1.6 `ports/freertos` і FreeRTOS V11.1.0 ARM_CM0.
QV/QK/QXK не входять у link. Стенд, GPIO, 48МГц, UART115200, MPU±4g,
GPIO I2C setup/hold6мкс і SPI375кГц збережено. DWT у Cortex-M0+ немає;
час вимірюється успадкованим SysTick64 та GPIO. Збережено перевірений
у ЛР4 NVIC/PRIMASK/PendSV guard у BSP та доповнено його логічною mask,
ISR depth і відкладенням kernel tick; джерела ядра не патчено.

## Запуск задач

BSP task-entry adapter звільняє bootstrap mask на вході першої QP задачі,
після відновлення PSP через SVC і до першого QActive_get_. Очікування IdleHook
тут давало взаємне блокування: перша порожня черга зупиняє задачу, а bootstrap
ще забороняє PendSV і kernel tick. Тепер IDLE не відповідає за запуск.
Після першого показу MPU його періодичний таймер зупиняється, щоб Logger
міг завершити початкову перевірку Flash. Controller надсилає SELFTEST, RUN та
CONSOLE_READY; регулярне опитування відновлюється за TX_ACK останнього frame.
Sensor3 і Bus4 випереджають Controller2 та Console2. Logger має native1.
Лише QP port translation unit має alias xTaskCreateStatic на BSP adapter;
FreeRTOS IDLE створюється штатно. П’ять native задач зберігають свої entry/argument і
QP priority; native mapping і статичні stack reserves наведено нижче. Джерела QP/FreeRTOS не змінені.

BOOT передається polled UART до запуску планувальника; Console більше не
використовує boot timer і не створює для BOOT додатковий TX event.
Build ID відрізняє готові збірки. CONSOLE_READY формується лише
після відповідей Sensor/ADC/Logger. Локальний тест утримує UART buffer протягом
модельної передачі115200; завершення надходить FromISR, а не негайним callback.

HardFault має власний ARM trampoline: кадр MSP/PSP читається до відновлення
аварійного MSP; у UART передаються PC/LR/frame/EXC_RETURN та END_FATAL.
Для недійсного покажчика кадр не розіменовується. Обробник перевірено на
реальних ARM інструкціях з перехопленим UART sink, без моделі MCU timing.

## Об'єкти і пам'ять

| AO | QP priority/ID | Native priority | Stack, Б | Queue slots | Власний стан/ресурс |
|---|---:|---:|---:|---:|---|
| Logger |1|1|704|6|SPI NOR, image, token, deferred requests |
| Console |2|2|632|12|UART TX, Q_NEW_REF frame, deferred output |
| Sensor |3|3|576|6|MPU policy, ADC/NTC, cookies/timers |
| Controller |4|2|896|12|Journal32, lid/LED, S1/S2/S3, frozen report |
| Bus |5|4|576|6|I2C pins, transaction, fault/recovery |
| IDLE |—|0|320|—|Системна задача FreeRTOS |

Bus стартує з `QF_prioSpec(5,4)`: QP IDs унікальні, native Bus4 вище за
клієнта Sensor3. Controller(native2,QP ID4) не є клієнтом I2C. Збережено max priorities5
і time slicing ЛР4. Console об'єднує старі cmd/uart_tx для бюджету RAM.
Інших прикладних задач, timer task чи heap у штатному build немає.
Task stacks3704Б разом із IDLE, окремо MSP1024Б. Попередній фактичний TASK
показував для IDLE80Б використання з384Б; поточні runtime HWM треба виміряти знову.
Форматування винесене з Controller_root/starting в окремі noinline helpers: сама
рамка Controller_root зменшилась із240 до40Б, starting — із208 до8Б у GCC callgraph.
Це статична перевірка рамок; runtime HWM досі потребує Wokwi.

Штатні статичні event pools:8×32,2×72,4×208,1×808Б, загалом2040Б.
Чотири TextEvt blocks потрібні також для можливого одночасного startup fault
і трьох readiness frames. Діагностичні profiles мають окремі резерви.
Перед оновленням UART frame вимикається тільки IRQ USART2, зі збереженням
попереднього enable state; SysTick/PendSV не входять у цю ділянку.
Runtime stack HWM, queue peak та pool min free читають після навантаженого S3;
їх не визначають із ELF. Нуль min free означає досягнення місткості pool,
а не автоматично витік. Точні Flash/RAM budgets усіх18 images — у manifest.

## Події

| Signal | Джерело → отримувач | Дані та володіння |
|---|---|---|
| BUS_REQ / BUS_DONE | Sensor ↔ Bus | op,cookie,timestamp,copy6bytes; immutable SmallEvt |
| SAMPLE | Sensor → publish → Controller | norm/temperature/status/duration/missed |
| COMMAND | UART ISR → Console → Controller | immutable LineEvt, початок команди, source, invalid |
| TEXT / TX_DONE / TX_ACK | AO → Console; UART TC ISR → Console → автор | Q_NEW_REF утримує frame до TC; далі Q_DELETE_REF |
| SAVE / SAVE_DONE | Controller ↔ Logger | frozen image + token; pointer на живий Journal не передається |
| VERIFY | Controller → Logger | Static event; повтори при busy згортаються в один deferred check |
| CANCEL / OP_TIMEOUT | TimeEvt → Controller → Logger | token відміненої операції, stale completion ігнорується |
| PROBE | PA9 ISR → Controller | час ISR; REACT GPIO на початку обробки |
| PERIOD/HOUSE/STEP/RETRY | QTimeEvt → свій AO | поновлення короткої ділянки роботи |
| ALARM | publish → Controller → Logger | контроль реакції під Flash |

Після post автор не змінює payload. Bus/Logger копіюють потрібні поля у private state.
Public AO_* є адресами отримувачів; інші AO не читають їхні private дані.
Main тільки створює статичні pools/queues/stacks. Усередині App немає native
queue/semaphore/TaskNotify/vTaskDelay API. Native FreeRTOS calls приховані в
офіційному порту/BSP; навмисні винятки належать тільки окремим Experiments builds.

Великий pool має один block: або SAVE, або приватний frozen REPORT/LOG.
Save під час stream відкладається; stream під час save може повернути busy.
Busy VERIFY не губить SAVE: Logger його defer/recall. Cancel token обробляється
і для ще не розпочатого deferred SAVE. Передавання UART використовує TC,
а не лише TXE. REPORT/LOG надсилаються по рядку з ACK, без burst allocation.

Kernel-facing ISR використовують тільки FromISR API; raw USART1 не викликає ядро. UART приймає bounded lines із backspace,
trim, English case normalization. Символи source0 відображаються до Enter; Backspace
надсилає erase sequence, Ctrl+U очищає введення. Неблокувальна echo-черга має64Б
у продукті та16Б у діагностичних профілях. Уже набране завершується перед новою
відповіддю, а нові символи під час передачі чекають кінця поточного frame.
Echo не розриває REPORT/TASK/RECORD; утримання TX buffer зберігається до TC.
Переповнення echo рахується окремим насичуваним лічильником LOST echo (до255)
і не очищає прийняту команду. Переповнення line pool/optional post рахується. QP tick викликається з FreeRTOS TickHook.

MPU, NTC і Controller HOUSE використовують одноразові QTimeEvt, тому один timer не накопичує
періодичні копії в черзі, поки AO зайнятий. Абсолютні32-бітні deadlines у мс
зберігають номінальний ритм; прострочені відліки згортаються з урахуванням missed.
Розрахунок перевірено на ранньому/пізньому виклику й переході через wrap.
Таймер MPU поновлюється на вході Sensor_idle після BUS_DONE. У waiting він
не озброєний; зміна періоду під час операції застосовується після її завершення.
Якщо читання тривало довше за період, наступне починається за першим майбутнім
номінальним deadline, а пропущені slots додаються до missed. Catch-up burst не
створюється. У fault працює retry100мс; NTC має незалежні таймери.

У host regression100мс зайнятості image_prepare раніше заповнювали Controller
до12/12 і викликали qf_port630. З одноразовими таймерами той самий тест
завершує SAVE/VERIFY, fault/recovery та наступне опитування. Це відтворення
класу переповнення, а не вимір MCU чи доведення черги в користувацькому Wokwi.
Поточний qstat зберігає peak і used для черг. Захисні assert залишаються
активними, джерела QP/FreeRTOS не змінені.

## Машини станів

П'ять HSM містять23 handler states разом із superstates.
`statecharts/*.svg` утворено з фактичних Q_TRAN/Q_SUPER у поточному коді:
суцільні стрілки — переходи, пунктир — успадкування обробки подій.
Внутрішні Q_HANDLED дії не рахуються окремими переходами. Controller.go
вибирає три mode states із успадкованого COMMAND/TX_ACK handler.
Числа намальованих ребер та станів — у `statecharts/counts.json`.

- Bus_ready містить idle/transfer/fault. Один I2C byte на RTC; SCL stretching
  зберігає позицію та поновлюється QTimeEvt з абсолютним deadline2мс.
  Три помилки ведуть у fault, клієнт отримує error reply; retry10мс.
- Sensor_active містить idle/waiting/fault. MPU timer поновлюється після BUS_DONE;
  прострочені deadlines враховуються при плануванні й початку читання.
  Після трьох відмов retry100мс, NTC незалежно опитується1Гц.
- Logger_active містить identifying/reading/idle/erasing/programming/polling.
  WIP опитується подіями через1мс; handler не чекає завершення Flash.
- Console_active містить idle/transmitting. Події під TX defer, TC звільняє ref.
- Controller_root містить starting/s1/s2/s3 і спільну продуктову політику.
  S1 без автоматичних SAVE, S2 — кожні10с, S3 —0.5с та далі1.5с, максимум35.

Snapshot ABI:32records×24Б, header16Б, CRC4Б, commit4Б —792Б.
Два банки0x7FD000/0x7FE000 по4096Б. Page program до32Б у межах256Б;
commit0xA53CC35A останнім. CRC image і кожного record перевіряються.
Старий банк залишається чинним до commit нового. RAM Journal після boot
починається порожнім, як у контрольній ЛР4; verify незалежно читає Flash.
`qp late`: timeout5мс інвалідує token, Logger скасовує роботу, completion
старого token дає LATE_IGNORED. Наступний SAVE має новий token.

## Межі метрик

STAT/rtc — wall time з preemption, не чистий CPU. Linker обгортає фактичний
QActive vtable dispatch; без Q_SPY qsId=0, тому AO визначається через QActive.prio.
Фактичний qstat src-9824e92b48cf має max RTC 61706/11872/11258/33761/3619 мкс
для QP IDs 1…5. Орієнтир RTC <1 мс у цьому capture не витримано; це wall time
із preemption, а не чистий CPU конкретного handler.
BSP має bounded electrical pacing; WIP/clock stretching не чекаються циклом у handler.

LOAD = window мінус відстежений IDLE, включає IRQ/kernel/framework/instrumentation.
TASK runtime — окремі native накопичені лічильники. Статуси задач читаються
по одному через vTaskGetInfo, щоб не тримати шість TaskStatus_t у RAM. Рядки
є близькими за часом спостереженнями, а не єдиним атомарним snapshot. irq_us теж накопичений;
не додавайте його до runtime чи LOAD повторно. `notify_dispatch` залишає старе
ім'я поля, але у QP вимірює self-post event, не native TaskNotify/context switch.
Незастосовні STAT loop/uart мають n=0; це відсутність виміру, не нульова ціна.
`OS_STARTUP first_task_us` фіксує вхід першої QP задачі після SVC; продуктовий startup —
STARTUP first_imu/first_ntc. `snapshot_bytes`792 описує wire image, SaveEvt block808.

Trace profile додає QP ID на три GPIO; його durations не підміняють main baseline.
GPIO AO intervals включають IRQ та switch tails. S3 sequence diagram — порядок
коду, який ще треба підтвердити фактичним trace.
Для бюджету Flash застосовано register init BSP, LTO і fixed-point NTC/norm. У GPIO half-period збережено6мкс при48МГц, але
повторний software divide замінено константою288циклів. Дані TX, спільні з IRQ,
мають volatile і бар’єр перед дозволом TX interrupt.
ARM arithmetic tests перевіряють4096 ADC codes та14892 norm boundary/random cases,
не всі можливі norm values. Ці зміни BSP — окремий фактор порівняння з ЛР3/ЛР4.

SysTick64 не повертає значення менше попереднього. Випадки такого кандидата
рахуються в OS_COUNTS clock_backsteps; вони не приховуються як величезний
додатний RTC після unsigned subtraction. Показник треба зберігати у raw captures.
NTC використовує unsigned division для доведених невід’ємних виразів,
зберігаючи точний результат для всіх4096 ADC codes. Це звільняє Flash без таблиць.

## Захист scheduler та винятків

rtos_lock має логічну lr4_mask_active на додачу до PRIMASK і зовнішнього NVIC
gate. Вкладений lock повертає окремий token і не звільняє зовнішню mask.
Outer token має власний marker, тому prior PRIMASK=1 з порожнім NVIC не
плутається з вкладеним token. Завершені protected writes передують зняттю
логічної mask, відновленню NVIC та перевірці відкладеного PendSV.

PendSV entry перевіряє EXC_RETURN: Thread/PSP, PRIMASK=0, kernel nesting=0,
tracked ISR depth=0 і logical mask=0. Інакше запит відкладається без входу
в штатний portASM. rtos_deferred_poll дозволяє повторний запит тільки у Thread
mode з тими самими gates; його викликають після unlock та з IdleHook.
USART2/EXTI запитують portYIELD_FROM_ISR до rtos_irq_exit; raw USART1 yield не викликає, щоб ознака
активного ISR зберігалася під час запиту перемикання. Bootstrap залишається
у першій QP задачі до QActive_get_. Ready guard і всі assert збережені.

rtos_tick не викликає ядро при logical mask, kernel nesting або вкладеному ISR.
Наступний безпечний SysTick відновлює elapsed kernel ticks із монотонного часу:
крок1мс для1000Гц або5мс для200Гц, максимум4 за один вхід. Повторний вхід
без нового elapsed інтервалу не додає зайвий tick. CTRL/LOAD/VAL SysTick не
переписуються для такого відкладення; апаратний годинник продовжує працювати.
OS_COUNTS defer — число відкладених входів, не кількість втрачених ticks чи
пропущених MPU-відліків. tick_body включає перевірку elapsed часу та виклики ядра.

ARM-тести виконують реальні BSP інструкції linked image з модельованим exception
delivery, NVIC і native tick sink. Для опублікованої src-19371acf1b3e вони
виявляють вхід kernel tick під held BSP mask і запит UART yield при tracked
ISR depth=0. Нова збірка проходить7 tick cases для1000/200Гц,18 switch cases
і12 UART cases. Це докази захисту цих шляхів, а не повне відтворення Wokwi Ready id25
чи вимір MCU overhead. Дані: build/scheduler-gate-regression.json та raw logs.

VCD lr5-metrics(2).vcd збірки src-5104b3e62993 підтверджує перехід від коротких
інтервалів IMU до майже1с:140 завершених запитів, типове читання близько25мс.
UART у тому самому capture підтверджує SAVE/VERIFY та нуль втрат. Це спостереження
не доводить точну причину зміни ритму. Timer-only src-19371acf1b3e потім також
мала60 IMU-відліків за60с, missed2891 і Ready id25 після DONE. qstat після
окремого перезапуску не показав накопичення Sensor queue; це не snapshot моменту
аварії. Наступні фактичні S3 завершувалися без FATAL, але навантажувальні вимоги не пройдено. Host-тест із читанням24мс і
NTC7мс перевіряє кількість успішних відліків та максимальну паузу, а також попередні
SAVE/VERIFY, fault/recovery і cancel cases. Його час не підміняє MCU виміри.
QUEUE у qstat тепер містить поточний used, прочитаний штатним FreeRTOS API.

## Пакети status та часові обчислення

У фактичному S3 src-74fb72ae5e91 два LineEvt утримувалися під час TX:
REPORT мав3664 dropped bytes,3956 RX bytes,997‰ LOAD,15 SAVE у60с.
SAVED generation23 після двох додаткових post-window SAVE був OK. Це не PASS
вимог S3. Raw UART і локальна негативна регресія — у build/status-burst-regression.json.

Для коректного status з обох UART ISR тепер зберігає bounded inbox128 запитів.
Його24Б містять кількість,мінімальний64-bit origin,64-bit суму і максимум зсувів та
число незавершених відповідей. Публікується статична QP подія; LineEvt/pool для
цих запитів не потрібний. Controller приймає batch і рахує latency кожного
запиту за точною сумою timestamps, а не за часом завершення UART передачі.
STAT command — тривалість callback (для status він може прийняти batch),
COUNTS commands і STAT command_latency n рахують окремі прийняті запити.
Тривалість повної відповіді UART цим показником не вимірюється.

Controller передає одну пару CMD receipt/STATUS на запит, послідовно за TX_ACK.
Якщо TextEvt зайняті, запит чекає HOUSE без allocation і без мовчазного skip.
До startup READY ACK такі відповіді не запускаються. Межа128, відмова notification
post та надмірний timestamp gap дають dropped bytes. Інші команди зберігають
попередній bounded LineEvt шлях. No heap, task stacks, source-chip burst280Б,
baud115200, GPIO pacing6мкс та MCU48МГц не змінені.

bsp_ms читає природний32-бітний HAL millisecond counter того самого SysTick;
uwTick збільшується разом із whole_us при читанні COUNTFLAG; SysTick_Handler
не додає другого HAL tick. Апаратний період1мс також у tick200 profile. Deadline
математика працює через unsigned wrap, app_ms округлює до kernel tick1/5мс.
Це прибирає64-бітне ділення з повторних timer/house операцій; bsp_now,
microsecond timestamps та їх clamp/backsteps лічильник залишилися SysTick64.
Norm використовує один32-бітний integer sqrt і точний binary32 rounding threshold;
NTC series terms мають доведений32-бітний діапазон, продукти залишилися64-бітними.
Усі4096 ADC і14892 ARM norm приклади збігаються з frozen reference, додатково
native test перевірив50638279 norm values, включно з усіма0…48000000.
Це окремі BSP/arithmetic чинники порівняння з ЛР3/4, не ефект самого QP.

На реальних ARM інструкціях прийнято40 запитів без LineEvt allocations;
перевірено overflow64, post rejection, timestamp gap та32-бітний us wrap.
На POSIX QP/FreeRTOS80 запитів дали80 receipts і80 STATUS, pending0;
SAVE/VERIFY та raw command count85 перевірено в тому самому сценарії.
Ці моделі не доводять нові wire timing,50Гц,35 SAVE чи Wokwi stack HWM.


## Приймання UART під логічною mask

Попередня d366 має14 правильних280Б пакетів на UART_FLOOD та114 dropped у REPORT.
Usart FIFOEN запитується, але його підтримку в Wokwi не припущено. Префікси
команд губилися навіть після раннього RDR читання, коли IRQ був закритий gate.
Сам VCD не дає внутрішнього моменту читання RDR; це пояснення перевіряється зміною.

Raw USART1 priority0 залишається enabled під rtos_lock і не викликає QP,
FreeRTOS, allocation, yield чи mutating SysTick64. ISR спочатку читає RDR,
потім зберігає byte+timestamp у статичний SPSC ring16 (15 корисних entries).
Максимум8 читань за один вхід; head публікується після DMB. Overflow/ORE
рахуються, прийняті байти не рахуються повторно в parser. Інші writers
спільних RX counters коротко закривають тільки USART1 на read-modify-write.

Kernel-facing USART2 priority1 під logical mask/nesting залишається закритим.
Producer виставляє ready hint при control character або8 queued entries.
Після release rtos_deferred_poll software-pend USART2; той читає до8 entries,
розбирає рядки і викликає FromISR із tracked IRQ depth. Ready очищується перед читанням; залишок знову встановлює hint.
Зайвий stale hint дає максимум один порожній IRQ, без втрати готового рядка.
Це скорочує full parser/accounting IRQ з280 до40 для40 status у моделі. EXTI, PendSV, Ready і kernel-tick guards збережені.

Raw clock читає HAL milliseconds і SysTick VAL без зміни COUNTFLAG чи64-bit
clock state. Consumer переносить його modulo32 age назад від SysTick64 now,
тому черга додається до command_latency. При pending HAL tick початок може
бути консервативно раніше до1мс; це timestamp RDR capture, не точний wire edge.
Перевірено wrap32-bit microseconds і HAL milliseconds. Clock backsteps
попереднього Wokwi залишаються обмеженням інструментації, їх не приховано.

Додатковий raw/TXE IRQ body cost входить у irq_us та віднімається від observed
Idle, якщо IRQ переривав IDLE; обидва fast paths тримають tracked depth, вкладений IRQ не дублюється. Це облік
instrumented interval, не повне виділення vector/epilogue чи чистої CPU вартості
framework. clock_read_locked лишається тільки під BSP lock, outer IRQ зберігає
depth до завершення timestamp update. END_FATAL і всі assert збережені.

test_rx_irq_arm.py виконує actual linked handlers/locks із modeled UART,
clock та QP sinks:15 cases. Прийнято40 frames із masked prefix, перевірено
ring overflow, budget8, release ordering, time wraps і Idle debit. Це не MCU
timing. Статичний RAM12280Б включає MSP1024Б. Console632Б замість704Б;
попередній d366 мав peak404Б, новий HWM треба виміряти після S3/os bench.

HOUSE/lid опитується10мс замість2мс, щоб скоротити500→100 polling events/s.
Debounce30мс дає номінально30…40мс після stable edge замість30…32мс;
планування під навантаженням може додати затримку. MPU20мс, NTC1Гц,
S3 SAVE deadlines та source-v5 pacing збережено. Host40 lid cycles пройшли;
нові фізичні latencies та S3 throughput ще очікуються.

## Обмежені групи I2C та codec

bsp_i2c_step виконує до4 існуючих I2C operations за один виклик. START/STOP,
9 clocks на byte, останній NACK та6мкс hold залишаються попередніми. WAIT
негайно повертає керування зі збереженими index/bit/phase; відновлення
продовжується з незавершеного біта. Виявлення BUS/NACK/2мс stretch timeout
залишається негайним. Bus AO не змінює ownership, пріоритети чи queue API.

ARM probe із модельованим GPIO підтверджує однаковий wire hash для старого
та нового драйверів: init17→5 викликів, accel12→3. Окремі випадки перевіряють
NACK/release, SDA BUS fault, stretch/resume посеред byte та stretch timeout.
Підтримка USART1 FIFO у симуляторі невідома; raw software ring не покладається
на неї. Drain до8 залишається bounded і в raw ISR, і в consumer.

CRC32 використовує4-entry table для2-bit кроків із тим самим reflected
polynomial0xEDB88320, init/final XOR та image layout. get_u32 читає окремі
байти, тому не потребує вирівнювання. Звичайний і аварійний decimal output
використовують один formatter:32-bit divide для значень доUINT32_MAX, повний
64-bit fallback для більших. Text capacity191+NUL, знак, truncation та full
UINT64_MAX збережені. ARM700 formatter cases,16 CRC cases,36 streaming cases і host4353 CRC
cases проходять; також повторено SAVE/VERIFY/CRC/cancel та ARM fatal IDs.

Новий runtime ще не виміряний. Попередній358 не виконав S3 performance:
139 RX dropped,1840 IMU samples,missed1139,LOAD997‰. Замість підтвердженого
Wokwi PASS тут наведено тільки фактичні дані та локальні regression checks.


## Передавання без повного обліку на кожен байт

USART2 спочатку знімає RX status/RDR. Лише TXEIE-active без RX/errors і ready
raw input використовує короткий шлях. Він не викликає QP, lock або yield;
один байт передається за попередньою TX/echo політикою. Depth охоплює весь
body, raw RX усередині нього не рахує той самий час повторно. Outer body cost
додається в irq_us/Idle debit, nested body залишається зовнішньому IRQ.
RX/errors/ready parser і TC завершення frame надалі мають звичайний FromISR
шлях і yield до зняття depth. TextEvt утримується до TC; live echo не змінено.

Actual ARM test TXE351→145 інструкцій,4→0 BSP lock calls для заданого входу.
Перевірено6 cases:один байт, IRQ/Idle cost, nested accounting, TC once/frame,
одночасний user RX і ready fixture line. Це не вимір Wokwi microseconds.
Native Console2 і Controller2 поступаються Sensor3 та Bus4; QP IDs не змінено.
У попередньому реальному385:0lost/1360responses,35збережень загалом,verify36OK,
але1950IMU/1009missed/992‰LOAD. Наступний0f18:2933IMU/missed33,1320/1320status,
34S3SAVE і VERIFY34OK без FATAL; LOAD992‰. Нові CRC/clock зміни ще очікують S3.

Для batched status command_latency вимірює перехід від першого RDR до
приймання batch Controller; серіалізація всіх відповідей у TX сюди не входить.
End-to-end wire response latency потребує окремого зіставлення VCD.

## Компактне ділення в BSP

32-bit unsigned helper має bounded normalization/subtraction та точний fast
path для divisor10. 64-bit EABI helper виконує64 restoring steps на ARMv6-M,
повертає quotient r0/r1 і remainder r2/r3; r4-r11 та SP збережено. Нульовий
дільник передається штатному weak callback. Optional C remainder adapter
зберігає pointer/NULL contract; він GC-вилучений зі штатного image як невикористаний.

Linked product8272u32/8507u64 пар і4zero-divisor callback cases перевірено
проти Python; native32core5000000 пар. Окремий force-linked probe повторює
ABI tests і C pointer/NULL; його ELF має власний hash, це не MCU firmware.
ARM4096ADC/14892norm та700 formatter cases також проходять із цим runtime.
Джерела:build/division-arm-validation.json,build/division-cabi-probe-validation.json.
Ці units без LTO; upstream QP/FreeRTOS незмінні. Flash32712Б, RAM12272Б зMSP1024Б;
усі18 profiles у фізичних32/12КіБ. Новий Wokwi timing не виміряно.

Host fixture очікує другий LOG_END і allowance для ACK перед VERIFY/qp late,
зберігає їхню відносну5мс паузу та assert усіх результатів. Wrapper app_post
фіксує окремо один deferred й один active CANCEL. Попередній несинхронізований
host ввів qp late під активний LOG і закономірно отримав ERROR busy;
його log збережено як host-slow-imu/early-cancel-input.log. Cadence assertion
>=90samples/4.8s,maxgap<150ms збережено; host час не підміняє MCU.

## CRC знімка та спільний tick

Controller фіксує header і32record layout через image_layout; CRC/commit у
SaveEvt лишаютьсяFF. Logger копіює immutable payload і перед кожним існуючим
32-byte payload program оновлює CRC не більш як32data bytes. Фінальний CRC
потрапляє в останній payload chunk; commit0xA53CC35A програмується окремо
останнім. Readback image_valid і CRC кожного record залишилися повними.
CRC/last_count поділяють private union, бо їхні live phases не перетинаються;
після readback відновлюється last_count. Нових станів HSM і pool blocks немає.
Aligned private image word stores використовують memcpy, з C aliasing rules;
compile-time assertions перевіряють alignment, CRC boundary і NOR page layout.

100мс busy delay у crc32_update Logger(native1) не утримує Sensor(native3):
host зафіксував5 нових стартів. Максимум CRC частини32байти; snapshot tests
перевірили793torn prefixes і6336corruptions, streaming CRC звірений із zlib.
Це перевірки логіки і linked ARM instructions, не значення Wokwi jitter.

clock_read_locked споживає COUNTFLAG і додає1000whole_us та1uwTick одночасно.
При затриманому SysTick IRQ HAL clock більше не відстає від уже спостереженого
wrap. Повторне читання або доставлений пізніше IRQ не додає той самий wrap.
Кілька повністю неспостережених wraps COUNTFLAG не зберігає; потрібне хоча б
одне спостереження за hardware period. Це обмеження не замінене нульовим error.
Приватні64-bit whole_us/clock_last мають4-byte alignment: ARMv6-M використовує
32-bit accesses, а спільний BSP mask збережений. Зовнішній ABI не змінено.

Виклики GPIO/RCC/NVIC і прямі startup MMIO порівняні з0f18 на скомпільованих
ARM sources із recording HAL sinks:11GPIO requests та їхні5fields збігаються,
як і всі7oscillator/5clock fields. Це не тест електричної поведінки периферії.

## Історичний exact-status shortcut (прибраний у поточній збірці)

У фактичному2fdb усі33пакети status збереглися,але38пропусків IMU лишилися.
Гапи39…49мс переходять через SAVE GO та його24.3мс UART burst. Перший такий
пакет має REACT через16.842мс після PA9; VCD показує довгу паузу між dispatch
edges. Це спостереження не доводить внутрішню причину блокування.

Новий raw_status лише при порожньому,чистому source1 parser перевіряє наявність
семиowned bytes і точний status\n,включно з переходом через кінець ring.
Поки tail не опубліковано,producer не може переписати ці slots. Після збігу
consumer віддає7slots і викликає той самий bsp_status_from_isr з першим raw
timestamp. Усі інші випадки проходять попередній parser із лімітом8байтів.
Ready очищується до читання й відновлюється при залишку,як раніше.
CRC,всі guards,FromISR,байтовий облік і відповіді не скорочені.

Private rx flags займають той самий64byte object;3reserved zero bytes явно
заповнюють попередній padding. memcpy читає8byte word із used/escape/invalid/cr/
discard/reserved; compile-time assert перевіряє span. Ненульовий CR теж веде
в generic fallback. raw_time насичує age значенням now перед unsigned subtract,
тому origin зберігає стару поведінку і не загортається при некоректному age.

Однакові44cases пройдені на попередньому та новому linked ARM ELF:
16початкових позицій ring,дві команди з bounded drain,split/stale prefix,
UTF8-invalid,near-match,CR/LF,escape,Backspace,zero-saturating clock та active TX.
Виміряний consumer:1514→730інструкцій у заданій моделі.
Це instruction counts зі stubbed arrival/post sinks,не MCU overhead чи Wokwi PASS.

## Пріоритет Controller та порядок captured origins

У фактичному1b91 shortcut не усунув43missed і з'явився один7byte rejection.
Старий Controller(native4) міг витісняти Sensor3 під час підготовки тексту.
Тепер QF_prioSpec(4,2) зберігає QP ID4,але дозволяє Sensor3 його витісняти.
Bus4 лишається вище Sensor3; Console2 і Logger1 збережені. Kernel tick і time
slicing ті самі,нових задач немає. Це явна зміна пріоритетів,не чистий ефект QP.

Host negative control:30мс busy formatting у Controller4 дають0Sensorstarts.
Той самий тест із Controller2 має >=1start. Три пакети по40запитів за100мс
при старій межі64 відтворюють RX loss,а при128 дають120receipts/120responses,
pending0 і VERIFYOK. Це POSIX behavior,не timing STM32.

Wire backlog1b91 має максимум41поданий,але ще не завершений status. Це не
атомарний inbox.pending,тому втрата не оголошується доведеним overflow64.
Попередній actual ELF окремо відкидає другий валідний запит із origins
1000900 і1000500us: unsigned delta стає величезною. Buffered RX,два UART
та документована похибка raw clock до1мс можуть змінити порядок origins.
VCD не показує точний внутрішній момент rejection; це відтворений механізм,
який узгоджується з однією втратою7байтів,а не доведена з одного VCD причина.

Batch тепер rebases first до мінімального origin. При зсуві на d додаються
d*count до64bit offset_sum і d до max_offset; новий offset тоді0. Для пізнішого
origin зберігається максимум offset,а не просто останній. Controller отримує
точні extrema і sum для кожного прийнятого captured origin тим самим способом.
Завдяки попередньому padding у24byte struct сума стала64bit без додаткової RAM.
Max spread обмежений UINT32_MAX,capacity128,тому сума <=128*UINT32_MAX і
не переповнює64bit. Unrepresentable span,overflow та post rejection рахуються.

128golden ARM vectors перевіряють random permutations,wrap,large sums і
exact min/max/mean sum проти Python. Незавершений точний parser fastpath
прибрано; input граматика і8byte consumer bound залишилися. Byte parser має
власні44grammar/ringcases. GPIO/RCC/NVIC setup,CRC,snapshot і всі guards ті самі.

## Фактична перевірка src-9824e92b48cf

У VCD lr5-metrics(10).vcd декодовано 36 пакетів по 40 status: усі 1440
запитів отримали receipt і повну відповідь; RX/ORE/TX/LOST нулі, FATAL немає.
36 SAVE завершені до REPORT, VERIFY generation=36 records=0. Межа планування
35 перевіряє завершення, тому вже поданий запит дав ще один SAVE; точний
CLI-критерій 35 цей результат не проходить. Це окреме поведінкове обмеження.

У REPORT 2964 IMU samples / missed=36, jitter max=22017 мкс, реакція
max=29132 мкс, LOAD=984‰. Фізичне STRESS вікно 60,013434025 с містить 2965
IMU starts; різниця один із completed samples є граничним ефектом.
36 gaps понад 30 мс мають 37,736…42,01625 мс і кожен перетинає SAVE GO.
GO також запускає 40-командний UART burst. VCD показує кореляцію, але не
ідентифікує точний внутрішній handler, який затримав черговий відлік.

Для 1440 FIFO-пар input→response повний STATUS закінчується через
49,5728…1554,589025 мс від stop bit вхідного рядка (медіана 769,9921 мс).
Firmware command_latency max=35,552 мс — час до приймання batch Controller;
його не можна подавати як end-to-end відповідь. Backlog peak=40, незавершених
відповідей наприкінці немає. Метрики черг, пулів, RTC і стеків після прогону
стосуються всього uptime, включно з подальшим S1 monitoring.

Поточний normal image виміряно; інші 17 профілів ще не виміряні у Wokwi.
Capture 267,082816 с не є годинним soak. Прошивку після цього VCD не змінено.
Джерело: build/wokwi-9824-vcd/{wire.json,wire-extra.json,evidence.json,uart.log}.

## Базові прогони S1/S2 тієї самої прошивки

VCD lr5-metrics(20261204-200232).vcd містить S1 та S2 по 60 с: IMU n=3000,
missed=0 в обох; NTC n=60, missed=0. S1 LOAD=625‰, S2 LOAD=661‰. У S2
завершилися 5 автоматичних SAVE (max 906171 мкс); незалежний VERIFY після
DONE читає generation=5 records=0. FATAL і втрат UART немає. Max IMU jitter
1001/3177 мкс відповідно: нуль пропусків не означає виконання будь-якої
межі jitter. Програмні/фізичні fault/recovery та годинний soak не перевірені
цим capture. Документи й evidence оновлено без зміни normal ELF або source ID.
Джерело: build/wokwi-9824-baseline-vcd.

## Фізична перевірка поточної I2C fault HSM

SDA clamp дає IO_BUS/MPU_FAULT value3, SCL clamp — IO_TIMEOUT/value2; після
звільнення обидві повертаються до MPU_RECOVERED та STATUS OK. EVENT і LOG
збігаються з CRC OK. SCL записано замість PA9 у D0; це fixture, не новий image.
За фізичними краями release→наступний Sensor start 77,2065 мс,
release→перший completion 93,561 мс. Останній інтервал містить retry phase,
ініціалізацію Bus і читання; його не подають як чистий timeout у high().
150 завершених невдалих спроб під затиском підтверджуються sensor_errors=150.
Дані та обмеження: build/wokwi-9824-scl-vcd/physical.json; аналізатор —
tools/analyze_lr5_i2c_vcd.py. Startup fault підтверджено наступним capture; годинний soak ще не перевірений.

## Startup BUS та фактичний wrap журналу

У current capture console/NTC/Flash запускаються під SDA clamp. first_imu_us=0
до release коректно відрізняє відсутність успішного IMU від ненульової кількості
невдалих STAT attempts. Після recovery реєструється перший успішний відлік.
38 LID_OPEN + 2 MPU події дали seq40. Останні 32 RECORD seq9…40 точно
збігаються з останніми 32 EVENT; CRC OK, SAVE/VERIFY generation1 records32.
Це реальна перевірка journal head/oldest при wrap, а не лише host test.
Після recovery 7119 completions за 142,383712 с без нових missed/errors.
Докази й відмінні межі startup/GPIO/report: build/wokwi-9824-startup-ring-vcd.
