# Порівняння ЛР3 і ЛР4

Поточний FreeRTOS **src-09884a344112** пройшов Smoke/S2 і storage S3 на всіх35 SAVE у Wokwi 20261130-143407. Control **src-d7e9e9ef0d87** ще очікує нових парних продуктових прогонів. Старі порівняльні таблиці нижче належать явно підписаним src-4878351b6358/src-75cad88558b9. [SPI зміна](spi-deadline-20261130.md).

## Підтверджений checks3 20261130-143407

Усі три BIN/HEX/ELF, scenario та diagram hashes збігаються. CLI captures повні, exit=0, усі VCD отримані. Smoke: 59 правильних RX bytes, 8 команд, SAVE/verify generation=1, notify50, RX/TX losses0. S2: 5 SAVE OK, verify5, MPU3000/missed0. S3: 35 SAVE OK, TIMEOUT0, verify35; усі35 поколінь послідовні.

У S3 є два REPORT: проміжний window46007591мкс із COUNTS saves30 та фінальний window60010160мкс із saves35. Причина помилкового post-check — Read-LR4-S3 читав перший REPORT і перший COUNTS. Новий parser вибирає останній завершений S3 block і його COUNTS, зберігаючи вимоги повного60с,35 SAVE та ненульового узгодженого verify. Реальний старий failing log усе ще відхиляється; якщо видалити фінальний REPORT і лишити46с, перевірка також відхиляє лог. Сирі original metadata не переписані; результат повторної перевірки: metrics/checks3-20261130-143407/revalidation.json.

Фінальні S3 показники поточного build: MPU n2930/missed70, max abs jitter24077мкс; RX dropped4726, ORE0; 35 probe, software max8321мкс, physical GPIO max8509.425мкс; command latency max1638567мкс; LOAD90.6%. sensor_errors0. OS_COUNTS TX після DONE належить новій S1 фазі; S3 TX loss не визначається цим полем. Stress wire містить усі9800 правильних bytes. Отже, Flash виправлена у цьому запуску, probe ціль<10мс виконана, O2/O3/O4 ще не виконані. Причина проміжного stats report може бути пов'язана з пошкодженими status commands після RX loss; окремого ручного stats у сценарії немає.

Усі6 TASK snapshots позитивні: вільно uart_tx136, storage248, event224, sensor344, cmd532, IDLE304Б; MSP використав408/768Б. Ці HWM стосуються цього запуску. Сирові дані, reference image, GPIO/clock пари та final report: metrics/checks3-20261130-143407.

CompareImpacts виконано на поточних двох image IDs; результати наведені вище. Попередні старі числові таблиці не переносяться на нову прошивку автоматично.

## Парні удари 20261130-150006

Фактичні поточні images: FreeRTOS src-09884a344112 та control src-d7e9e9ef0d87, одна дата/CLI/API, усі image/scenario/diagram hashes збігаються, усі4 captures exit=0 та з VCD. Marker активний LOW; у кожному VCD рівно30 pulses по40000мкс. У S3 всі30 pulses повністю всередині LONG_TASK для обох реалізацій.

| Сценарій | Journal control | Journal FreeRTOS | Live EVENT control | Live EVENT FreeRTOS |
|---|---:|---:|---:|---:|
| S1 |30/30|30/30|30|30|
| S3 |0/30|30/30|0|22|

Усі records у журналі — IMPACT, послідовності1…30 без повторів, час зростає, CRC OK; norm=2200 мг. S3 FreeRTOS втратила live EVENT seq2,3,4,6,16,21,24,29; ті самі записи присутні у log. UART_TX VCD підтверджує саме22 emitted EVENT frames, отже це не помилка CLI log parser. Також UART має34 EVT probe rows при35 опрацьованих probes. Source queue дозволяє втрату urgent telemetry при переповненні; кількість TX drops завершеного S3 окремо не зафіксована.

OS_COUNTS tx_dropped друкує tx_drops-phase_tx_drops поточної фази. Після DONE починається S1 і phase counter перевстановлюється; тому попередня інтерпретація після-run значення0 як доказу нульових S3 TX losses була неправильною. Докази live rows та journal наведені окремо, raw captures не змінено. Діагностичні JSON checks3 й текстові висновки уточнено.

Сценарії після log виконують явний save/verify: S1 control generation2 records30, FreeRTOS generation1 records30; S3 control generation37 records0, FreeRTOS generation36 records30. Отже, правильність журналу й явного фінального збереження підтверджена. Висновок про автоматичний snapshot до цього додаткового save окремим verify не вимірювався. S1 impact звіти охоплюють приблизно13–14с і не підміняють baseline60с.

O1 detection складова30/30 під Flash підтверджена; probe<10мс перевірена окремим checks3 на тому самому RTOS image. REACT у impact diagram реагує на PA9 probe, тому її не використовують як latency IMPACT_MARK→детекція. O2/O3/O4 та live telemetry reliability ще не виконані. Сирові файли, декодування, hash identities, physical intervals та reference images: metrics/impacts-20261130-150006. Далі CompareFaults.

## Фізичні несправності 20261130-152127

Усі6 captures пройшли: RTOS src-09884a344112 і control src-d7e9e9ef0d87; BIN/HEX/ELF, scenario/diagram hashes збігаються, CLI exit0, VCD наявні. Для кожного отримано рівно2 journal RECORD: MPU_FAULT(value3 для SDA або2 для SCL), потім MPU_RECOVERED(value0), seq1/2, CRC OK, час зростає. Після звільнення MPU=OK/norm1000, NTC=OK/temp250, lid=CLOSED. Лічильник фінального REPORT містить8 команд runtime fault або7 startup commands; RTOS додатково виконав tasks після нього. RX dropped/ORE=0/0.

| Сценарій | Control | FreeRTOS | Фізична перевірка |
|---|---|---|---|
| SDA затиснута |BUS → recovered|BUS → recovered|LOW2.204с /2.349с|
| SCL затиснута |TIMEOUT → recovered|TIMEOUT → recovered|LOW2.209с /2.348с|
| Старт SDA=0 |first_imu0 →1459335мкс|first_imu0 →649906мкс|clamp був активний від початку|

Останні timestamp є абсолютним діагностичним часом кожного MCU, не порівнянням latency від звільнення: моменти утримання та bootstrap різні. Для SCL всередині фізичного clamp IMU GPIO pulse мав control min/avg/max1800.35/1864.35/3855мкс, RTOS1500.875/1836.04/3849мкс. Це wall interval із preemption/retry setup, а не ізольована тривалість одного driver wait. Номінальний HAL timeout2мс має квантування1мс. Утримання та UART fault/recovery звірені з VCD.

Парсер report тепер розпізнає REPORT після злитого CMD echo: з цих6 файлів отримано всі12 завершених REPORT; raw bytes не змінено. First-IMU zero/nonzero та лічильники взято з відповідних before/after reports. Reference images, сирі файли, hashes, UART assertions і VCD intervals: metrics/faults-20261130-152127. Дані fault sensors_errors>0 очікувані й не приховані. Висновок: fault/recovery логіка проходить; S3 performance цілі з попередніх розділів ще не виконані. Наступний Os перед частотними й тривалими прогонами.

## Досліди ОС 20261130-153859

П'ять captures відповідають поточним variants: os-tests src-d26454201fd9, stack-fault src-022aef185e57, stack-unchecked src-1be24de8537d, heap-fault src-815633a29508, tick100 src-c5144e7834c1. BIN/HEX/ELF, scenario та diagram hashes збігаються. Рядки вимірів звірено з фізично декодованим UART_TX VCD. Штатна src-09884a344112 у цьому кроці не змінюється.

| Дослід | Фактичний результат | Статус |
|---|---|---|
| Mutex проти binary | wait9324 проти50007мкс; low effective priority3 проти1, base1/high3/medium2 | Успадкування підтверджене |
| Queue без очікування | capacity4, attempts32, accepted4, lost28, drained4, duration3157мкс | Підтверджено |
| Queue із timeout5мс | ті самі4/28/4, duration143521мкс | Підтверджено |
| Starvation | duration100029мкс, idle_cpu_us0, starving3/event4 | Підтверджено |
| Notify dispatch | n50, min/avg/max197/201/310мкс | Діагностична метрика |
| Tick body1000Гц | n689, min/avg/max23/62/203мкс | Діагностична метрика |
| Stack hook | фізичний FATAL stack_overflow, CLI exit0 | Очікуваний hook спрацював |
| Heap hook | фізичний FATAL heap_exhausted, CLI exit0 | Очікуваний hook спрацював |
| Unchecked stack | лише OVERFLOW_UNCHECKED, без guard_changed_words/hook_disabled | Неповний capture |
| Tick100 S3 | auto off отримано як auto ff; S3 не почався, CLI exit42 | Немає S3 вимірів |

Усі6 TASK rows діагностичного os-tests завершені, вільний мінімум стека: cmd748, uart_tx168, IDLE304, event264, sensor168, storage96Б. Ці резерви й HWM належать окремому os-tests image, не штатному S3. Notify dispatch не є виміром усієї вартості context switch або console command latency. Черги розрізняються за фіксованим порядком os all: nonblocking, потім timeout5мс. Сирі файли, декодування, числові assertions та точні reference images: metrics/os-20261130-153859.

OsFinish повторює тільки2 неповні досліди. Unchecked scenario чекає hook_disabled=1, post-check вимагає guard_changed_words>0. Tick100 використовує20мс між консольними ASCII bytes та200мс після ready, щоб стартувати діагностичний S3; перевіряються повний60с REPORT,35 SAVE, verify та kernel_tick_hz100. Firmware, фізичний UART_FLOOD280bytes@115200,35 bursts і timed S3 не змінюються. Подача console input відрізняється від1000Гц baseline, тому це не доказ виправлення RX і не тотожний end-to-end console protocol. Первісний невдалий capture збережено.

## Завершення дослідів ОС 20261130-162324

Обидва captures OsFinish мають CLI exit0; BIN/HEX/ELF, scenario і diagram hashes збігаються з поточними variants. У фізичному UART_TX unchecked-stack передав повний рядок: guard_changed_words131, hook_disabled1, без FATAL. Це фактичне пошкодження131 слова приватного guard за малого стека з вимкненим hook; разом із попереднім stack-fault підтверджено обидва режими досліду. Довільне переповнення без контролю цим не вважається безпечним.

Tick100 src-c5144e7834c1 завершив S3 window60013277мкс, усі35 SAVE OK з generation1…35, verify35, шість TASK rows і kernel_tick_hz100. Read-LR4-S3 повторно підтвердив strict storage PASS, вибравши останній повний REPORT після проміжного window810632мкс. Усі35 LONG_TASK pulses узгоджені зі SAVE; різниця software−GPIO35.5…39мкс. Фізичний UART_FLOOD містить startup marker SOURCE_V5_READY, після якого рівно35 bursts по280 bytes, кожен40 рядків status, разом9800 bytes. Навантаження не послаблене.

| S3 показник | 1000Гц, src-09884a344112 | 100Гц, src-c5144e7834c1 |
|---|---:|---:|
| Instrumented LOAD |90.6%|61.2%|
| MPU n / missed |2930 /70|2966 /35|
| MPU avg/max wall, мкс |10879 /22083|6890 /13651|
| IMU max abs jitter, мкс |24077|20013|
| RX dropped / ORE |4726 /0|5009 /0|
| Command latency avg/max, мкс |354355 /1638567|289200 /1524431|
| SAVE count / verify generation |35 /35|35 /35|
| SAVE avg/max wall, мкс |1176089 /1597012|711460 /791081|
| Probe software max, мкс |8321|7735|
| Probe physical max, мкс |8509.425|7884|

Для100Гц усі35 probe мають фізичну пару: min/avg/max288.5/1286.333/7884мкс; GPIO−timestamp50.5…220.025мкс. Notify bench тут не запускався, n0 не є виміряним нулем. Tick body100Гц n6137, min/avg/max23/94/281мкс. TASK high-water вільно: cmd524, uart_tx136, IDLE304, sensor344, event224, storage272Б; MSP використав408/768Б. OS_COUNTS tx_dropped0 після DONE стосується нової S1 фази, не завершеного S3.

Console setup і після-run commands100Гц вводяться по одному byte через20мс;1000Гц capture мав звичайну подачу команд. Timed S3 hardware flood однаковий і підтверджений VCD, але протокол усієї консолі не тотожний. Порівняння показує спостережені результати двох captures, не ізолює кожну різницю тільки до частоти тіку. LOAD і missed поліпшилися, RX втрати зросли; O2/O3/O4 залишаються невиконаними. Сирі captures, reference images, decoded UART, GPIO пари та числовий аналіз: metrics/osfinish-20261130-162324. Блок дослідів ОС завершений; далі парні частотні прогони.

## Історичні парні результати 20261130-112329

Запуск 20261130-112329: control **src-75cad88558b9**, FreeRTOS **src-4878351b6358**, одна дата, CLI 0.29.1 і Wokwi API 1.0.0-20261126-gb061761c. BIN/HEX/ELF та diagram/scenario hashes збігаються. Чотири повні captures S1/S2 мають exit=0, REPORT/DONE/verify і VCD понад 60 с. Пульси LONG_TASK узгоджені зі всіма SAVE, включно з bootstrap control, з відмінністю duration менш ніж 100 мкс. Сирі дані, точні reference images, аналіз і partial status: metrics/baseline-20261130-112329.

| Показник | S1 control | S1 FreeRTOS | S2 control | S2 FreeRTOS |
|---|---:|---:|---:|---:|
| MPU читань за 60 с |3000|3000|2935|3000|
| MPU missed |0|0|65|0|
| MPU max abs jitter, мкс |1012|145|267009|1319|
| MPU avg abs jitter, мкс |1000|18|1444|44|
| MPU wall avg, мкс |5687|9124|5687|9501|
| SAVE max, мкс |не було|не було|261201|602018|
| LOAD busy, % |32.8|71.2|35.2|73.3|
| RX dropped / ORE |0/0|0/0|0/0|0/0|
| TX dropped |окремої черги немає|0|окремої черги немає|0|

У S2 FreeRTOS продовжує всі 3000 періодичних читань під час Flash, control має 65 пропущених відліків. При цьому SAVE wall time та інструментований LOAD вищі у FreeRTOS. STAT wall включає витіснення, native TASK runtime включає приписаний ISR time; LOAD двох реалізацій має описану відмінність підрахунку. Ці цифри не доводять зменшення чистого CPU time. П'ять S2 SAVE та verify успішні в обох: control generation=6 з урахуванням bootstrap SAVE, RTOS generation=5. Обидва journals порожні за відсутності продуктового впливу.

Після S2 всі 6 FreeRTOS TASK rows отримані: мінімум вільного стека uart_tx 136 Б, storage 248 Б, event 272 Б, sensor 344 Б, cmd 532 Б, IDLE 304 Б. MSP використав 408/768 Б. S3 та стреси можуть змінити HWM.

## S3: повний capture, помилка storage

Пару повторено 20261130-123705: обидва CLI exit=0, повні UART та VCD понад 60 с, всі image/scenario/diagram hashes збігаються. Control працює коректно з Flash, але FreeRTOS не пройшла storage перевірку. Первісний сценарій чекав лише SAVED status=OK і пропускав generation=0; новий Read-LR4-S3.ps1 перевірив реальні дані: control PASS, FreeRTOS FAIL. Це не новий успішний baseline PASS.

| Показник S3 | Control | FreeRTOS |
|---|---:|---:|
| SAVE успішних / спроб |35/35|5/35|
| SAVE TIMEOUT |0|30|
| Останнє SAVE generation |36, включно з bootstrap|5|
| verify generation |36|0|
| MPU n / missed |2545 / 455|2931 / 69|
| MPU max abs jitter, мкс |278112|25183|
| RX dropped / ORE |5355 / 0|4619 / 0|
| Probe реакцій |35|35|
| Probe software max, мкс |264649|8172|
| Probe фізичний GPIO max, мкс |264657.75|8784.0|
| Command dispatch max, мкс |1788205|1558566|
| LOAD busy, % |54.3|88.3|

RTOS має перші п'ять SAVE OK, шостий із початком t_us=8446817 — TIMEOUT; наступні 29 також TIMEOUT. Наприкінці snapshot_scan повернув status=OK generation=0: сканування не знайшло валідного знімка. Це не доводить, чи причина в самих збережених bytes або читанні SPI. У поточному S3 VCD SPI не записано, тому root cause не встановлено. Software SAVE duration і LONG_TASK можуть мати різні межі через витіснення до/після GPIO; найбільшу відмінність 33440.25 мкс збережено, а не приховано. Сирі дані, всі пульси, exact reference images та validator: metrics/s3-20261130-123705.

Physical UART_FLOOD decode містить рівно 9800 правильних bytes / 1400 status lines. MEM rx_bytes=9095 включає також 22 console bytes; частина фізичних bytes не відображена в лічильнику, попри ORE=0, а 4619 відкинуто програмним RX ring. Ці рівні втрат не змішуються. Перевірки RX/generation не обходяться зменшенням stress або збільшенням таймаутів.

Probe складова O1 <10 мс виконана у цьому capture, але удари 30/30 ще не перевірені. O2 missed=0 та jitter<2 мс, O3 RX=0 та O4 command<50 мс у S3 не виконані. Стекові HWM позитивні: мінімум uart_tx 136 Б, event 224 Б, storage 248 Б; решта як у S1/S2. Подальша оптимізація й надійний Flash залишаються невиконаною технічною роботою.

Короткий s3-spi 20261130-132629 отримано; він локалізував збій на readback після шостого commit. Старий SPI polling містить підтверджений host-тестом stale-status race. Поточний кандидат src-09884a344112 очікує checks3; попередні числові результати нижче й вище залишаються підписаними старими source IDs.

## Що ще не підтверджено

Залишаються парні частотні прогони, годинний S2 та завершальні порівняння. Цілі O2/O3/O4 S3 не виконані; Flash35/35, удари30/30, фізичні faults і всі наведені досліди ОС вже підтверджені вище. Нульовий n у probe/command latency S1/S2 не дає виміряного max. Числа історичних builds не переносяться на поточні images.

## П'ять гіпотез саме з реєстру ЛР3

| Гіпотеза | Застосований механізм | Історичне спостереження a446 | Потрібний доказ ЛР4 | Поточний вердикт |
|---|---|---|---|---|
| O1 probe <10 мс, удари 30/30 у Flash | event4, sensor3, storage1, очікування WIP зі сном | GPIO probe max400,494 мс; удари S3 0/30 | CompareImpacts і checks3 на src-09884a344112 | Удари30/30 і окремо probe max8509.425мкс підтверджені; це різні сигнали |
| O2 missed=0, max abs jitter <2 мс при50Гц | xTaskDelayUntil, вищий пріоритет MPU | jitter max415774 мкс, missed701 | Ті самі60с S1–S3 | S2 missed0; поточний S3 missed70, max abs jitter24077мкс — умову не виконано |
| O3 RX drop=0 і HELP=0 | RX wake, bounded queues, async UART | dropped5355 B, 34 HELP | Той самий9800B/1400lines; також TX drops | Поточний S3 RX dropped4726; live impact EVENT22/30 при journal30/30 — умову не виконано |
| O4 max dispatch <50 мс | Окремий cmd і backpressure | max1926359 мкс | Та сама межа статистики | Поточний S3 command latency max1638567мкс — умову не виконано |
| O5 після оптимізації 200Гц без missed | Пріоритетна періодика; GPIO-драйвер збережено | 100Гц без пропусків, 200+ фактично124,87Гц | П'ять парних частотних прогонів | Умову оптимізації I2C не виконували; сам RTOS не скорочує час транзакції |

Позитивні риси super loop також перевіряються: один стек, простіший стан, відсутність ядра і синхронізації, менший код. Приріст пам'яті береться з ELF, а не з попереднього планового бюджету ЛР3.

## Шість дослідів ОС

1. `os pi mutex` / `os pi binary`: однаковий ресурс, low1 тримає8мс, high3 чекає, medium2 працює40мс. Wokwi wait9324 проти50007мкс; low успадкував3 лише з mutex. Діагностичний ресурс представляє спільну шину; штатні I2C/SPI мають різних власників.
2. `stack-fault`: мала область sensor64 слова; фізичний FATAL stack_overflow отримано. Приватний guard ізолює навмисне пошкодження від сусідніх об'єктів. Штатний S3 HWM знято окремим checks3.
3. `stack-unchecked`: та сама мала область без hook. OsFinish зафіксував131 змінене слово guard, hook_disabled1, без FATAL. Дослід не доводить безпечність довільного переповнення.
4. `os starve`: Wokwi100029мкс без блокування sensor3, idle_cpu_us0; event має вищий пріоритет4. Це вимір STM32, окремий від host-перевірки.
5. `os queue` / `os queue block`: Wokwi в обох accepted4, lost/timeout28, drained4; тривалість3157 проти143521мкс при timeout0/5мс.
6. `heap-fault`: heap_4=64Б, справжня невдала алокація завеликої черги; FATAL heap_exhausted отримано фізично. OsFinish завершив S3 при100Гц,35/35 SAVE і verify35; перша невдала спроба та відмінність подачі консолі збережені як обмеження. HAL SysTick залишається1000Гц.

## Межі поточних доказів

- Поточні S2/S3, удари, faults та досліди ОС включно з100Гц мають фактичні дані вище; повний набір частот і soak ще відсутні. S3 performance цілі O2/O3/O4 не виконані.
- Через LTO ядро частково зливається в ltrans. У пакеті є фінальні map/ELF і загальний точний розклад RAM; точний приріст Flash кожного kernel object не вигадано. Це окреме обмеження атрибуції.
- Номінальна1нс VCD не означає точність MCU1нс. Абсолютні епохи VCD, MCU та journal не віднімаються між собою.
- Фізична втрата живлення NOR і точна межа debounce/температурного фільтра не доводяться тільки програмною моделлю.
- До остаточного звіту додаються логи, trace із видимим витісненням, посилання на справжні коміти й тег lab4.

Історичний етап UART-оновлення використовував RTOS src-36b2b0b6440a і control src-5c35923c8924; обидва мають однакове точне перетворення часу. Старі src-a44612f2dea3 та src-c6ac3a188e70 не видаються за ці нові парні прогони.

Історична пара: RTOS src-be57aaa07b33, control src-66f04bf11699; Smoke і S1 пройдені, RTOS S2 завис. Повний SRAM виявив невідповідність highest-ready пріоритету. Тодішній кандидат RTOS **src-7c1b4fe9e845**: SysTick/PendSV3, UART0, EXTI1; контроль **src-66f04bf11699** залишено з SysTick1. Clock-алгоритм спільний; різниця NVIC явна. Нові Smoke/S2 ще очікуються. Дані: [scheduler](scheduler-20261129.md). Старі числа S1 не підписуються новим RTOS build.
