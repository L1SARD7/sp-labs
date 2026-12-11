# Три реалізації

Поточна src-9824e92b48cf має фактичний S3: 1440/1440 status, нуль втрат UART,
36 SAVE та VERIFY generation=36. Нові S1/S2 на цій же збірці мають по 3000
IMU samples, missed=0; S2 SAVE=5 та незалежний VERIFY generation=5 OK.
Годинний S2 додав 180000 IMU без пропусків і VERIFY generation=359 OK.
FATAL немає; у S3 missed=36 і затримки залишаються. Функціональне завершення не дорівнює виконанню часових вимог.
Історичні ЛР3/ЛР4 не підміняють нову одночасну трійку.
CompareBaseline записує дату, API, CLI, firmware hashes і raw evidence.

| Статичний бюджет, Б | ЛР3 control | ЛР4 | QP/C |
|---|---:|---:|---:|
| Flash image | 23056 | 32032 | 32712 |
| data+bss | 4364 | 11432 | 11244 |
| Alignment | 4 | 0 | 4 |
| MSP reserve | 3072 | 768 | 1024 |
| RAM incl. MSP | 7440 | 12200 | 12272 |

Джерело: build/reference-images.json, ELF/map/BIN hashes. Статичні числа не є runtime HWM.

## Центральні runtime показники

| Метрика | ЛР3 | ЛР4 | QP/C + FreeRTOS | Метод |
|---|---|---|---|---|
| Max PA9→REACT, S3 | Очікується | Очікується | REPORT: 29,132 мс | Firmware; фізичні edges окремо |
| Max abs IMU jitter / missed, S3 | Очікується | Очікується | 22,017 мс / 36 | REPORT 60,012308 с, period 20 мс |
| Command admission max, S3 | Очікується | Очікується | 35,552 мс | REPORT, n=1440; не full response |
| Full wire response max, S3 | Очікується | Очікується | 1554,589 мс | Кінець input line → кінець STATUS, VCD FIFO |
| RX bytes/loss/ORE, S3 | Очікується | Очікується | 10083 / 0 / 0 | 36 фізичних пакетів × 280 Б; REPORT включає setup |
| Long SAVE max / завершень | Очікується | Очікується | 1638,849 мс / 36 | STAT storage; заплановано 35, overshoot 1 |
| Instrumented LOAD, S1/S2 | Очікується | Очікується | 625 / 661‰ | REPORT busy incl. IRQ/kernel/framework |
| IMU n / missed, S1/S2 | Очікується | Очікується | 3000 / 0 в обох | Два окремі 60-секундні REPORT |
| Max absolute IMU jitter, S1/S2 | Очікується | Очікується | 1001 / 3177 мкс | REPORT; середній abs 13 / 37 мкс |
| Автоматичні SAVE / VERIFY, S2 | Очікується | Очікується | 5 / generation 5 OK | VERIFY після DONE без ручного SAVE |
| Чистий kernel/framework overhead | Не виділено | Не виділено | Не виділено | Потрібне окреме CPU attribution |
| Stack / queue peak після S3 | Очікується | Очікується | Min free PSP 92…236 Б; MSP 464/1024 Б | Увесь uptime; queue peak 1/2/3/5/1 |
| Pools / max RTC по AO | — | — | Min free 2/1/1/0; max RTC 61,706 мс | qstat за весь uptime, wall time |
| Resource wait, діагностика | — | PI дослід окремо | owner0,630 / mutex118,263мс | Окремі diagnostic images, не normal S3 |
| Startup IMU/NTC | Очікується | Очікується | 142,584 / 141,892 мс | STARTUP |
| Найвища перевірена частота без missed | Очікується | Очікується | 50 Гц штатна; 100 Гц штатна FATAL, helper missed=56 | Точна межа не визначена; різні ELF не змішуються |
| Година S2 і незалежний post-run verify | Очікується | Очікується | 3600,000998 с; 359 SAVE, VERIFY 359/0 OK | Та сама NOR instance; без ручного SAVE після DONE |

Числа в прикладах методички не є вимірами цього стенда. Продукт зберігає
MPU20мс, поріг2g/rearm1.8g, NTC1Гц/третій відлік поза5…30°C, debounce30мс,
Journal32/CRC. Performance targets та FR IDs звіряються з початковим PRD;
512КіБ/96КіБ з прикладу не застосовуються до цієї плати32/12КіБ.
Завершення сценарію може співіснувати з невиконаною performance вимогою.

## П'ять гіпотез

1. Immutable snapshot та власник ресурсу збережуть30/30 ударів під Flash:
   CompareImpacts, journal RECORD проти фізичних40мс pulses. Live EVENT і PA9
   probe — інші канали, їх не підміняють один одним.
2. Короткі byte/chunk RTC зменшать S3 jitter/missed проти ЛР4 при тому самому
   period20мс. Врахувати n/максимум/пропуски; QP сам не прискорює I2C.
3. Власник Console і bounded queues зменшать UART втрати:фактичні wire bytes,
   rx_dropped/ORE, коректні команди та журнал; TextEvt loss рахується окремо.
4. Event owner скоротить очікування високого клієнта на low Logger у
   контрольному shared-SPI досліді з medium Console. Перевірити max wait і PI.
5. QP має ціну dispatch/queue/pools; наперед нижчий CPU не припускається.
   Порівняти Flash/RAM, S2 LOAD, S3 HWM/pools, tick200, long-RTC/chunks.
   Register init, fixed-point і об'єднання cmd/uart_tx є окремими факторами.

Після captures для кожної потрібні факт, абсолютна/відносна різниця,
raw source та підтверджено/спростовано/неповні дані. n=0 не перетворюється
на нульовий max. Переможець за timing/PRD ще не встановлений.

## Проблеми підготовки й наявний доказ

| Проблема | Виправлення | Доказ |
|---|---|---|
| Framework + HAL/FP не вміщалися | Статичні pools,5AO,register init,LTO,fixed-point | ARM link18images,manifest |
| ADC time event могла бути повторно озброєна | adc_pending,disarm/rearm | Real QP/FreeRTOS host |
| Busy VERIFY губив SAVE | Defer SAVE,coalesce VERIFY | Host із навмисно повільним read та повторними командами |
| RTC писав у slot0 без Q_SPY | QActive.prio замість qsId | ELF audit; actual qstat має ненульові per-AO n |
| Strict queue overflow | Explicit margin / count rejected | Host qf_port630,accepted3/lost47 |
| Exhausted pool | Optional FromISR allocation і GC | Host qf_dyn630,accepted1/lost49/free1 |
| Startup fault міг зайняти TextEvt разом із readiness | Чотири TextEvt у main | Статичний бюджет; startup-bus підтверджено окремим current capture |
| Порожня консоль: bootstrap чекав IDLE, перша QP задача чекала чергу | BSP adapter звільняє mask перед QActive_get_ | Negative/positive host regression та actual ARM entry audit; поточний normal startup підтверджений; fault-профілі очікуються |
| Змішувалися конфіги контролів і головний image | Один кореневий wokwi.toml та build/firmware.hex і build/firmware.elf | Перевірка комплектності архіву та hashes готових images |
| Вкладені текстові буфери збільшували стек HSM | No-inline formatting helpers, більші PSP/MSP reserves, поточний TaskStatus замість масиву | GCC callgraph; host paced UART; поточний normal HWM зафіксований у VCD; інші профілі очікуються |
| Build ID міг застаріти у diagnostic cache | BSP identity unit FORCE + embedded-ID assertion | Повторна збірка18images |
| Періодичні time events заповнювали Controller під час довгого SAVE RTC | Одноразові таймери з абсолютними deadlines та missed | До зміни: host qf_port630,Controller12/12; після: повільний SAVE100мс і продовження polling проходять |

Це compiler/source/host перевірки, а не вигадані Wokwi аварії.
Стани/ребра намальованих HSM пораховано в statecharts/counts.json.
Кількість implicit states ЛР3/4 і scope порівняння LOC потребують ручного
узгодження; тут не підставлено умовні нулі. Локальні raw logs доступні у build/host-*.

Реальні Git URLs/тегlab5,3–4хв відео, фінальний звіт та кількісний вибір
підходу додаються після фактичних тестів. Їх виконання цим пакетом не заявляється.

BSP guard для PendSV має EXC_RETURN check, ISR depth, logical mask та Thread-only
deferred polling. Kernel tick у захищеній ділянці відкладається з bounded replay.
Їхня вартість увійде у наступний Wokwi overhead; це окремий чинник від QP/C.
Попередня src-19371acf1b3e фактично не пройшла S1:60 MPU samples за60с,
missed2891, Ready id25 після DONE. ARM регресії поточної BSP не означають
нового Wokwi PASS; raw negative/positive evidence у build/scheduler-gate-regression.json.

Фактична src-74fb72ae5e91 завершила S2/S3 без FATAL; VERIFY generation6/23 OK.
Її S3 мав 1410 IMU, missed1588, LOAD997‰, rx_dropped3664. Це історичні дані,
а не результат нинішнього image. Raw evidence і наступні регресії збережені.

## Фактичні S3 з VCD

| Build | Пакети по 40 status | IMU n | Missed | RX dropped | SAVE у REPORT | VERIFY generation |
|---|---:|---:|---:|---:|---:|---:|
| src-415dfdca13d9 |31|1401|1566|6054|30|32|
| src-358e6fa3a90e |17|1840|1139|139|15|18|
| src-d3668abaae6b |14|2411|573|114|9|11|
| src-385d1e314571 |34|1950|1009|0|33|36|
| src-0f18b2dd04f0 |33|2933|33|0|32|34|
| src-2fdb85c6457e |33|2962|38|0|32|33|
| src-1b91b8768750 |34|2957|43|7|33|34|
| src-9824e92b48cf |36|2964|36|0|36|36|

У цих восьми captures UART_FLOOD декодується без framing errors; FATAL немає.
VERIFY перевіряє читання snapshot, а не ритм IMU. SAVE GO запускає пакет команд,
тому різна кількість SAVE змінює навантаження. Це історія дослідів, а не
benchmark із фіксованою однаковою кількістю вхідних запитів.

Поточний normal build: 36 пакетів, 1440 receipts і повних відповідей, усі
36 SAVE завершено у REPORT, без після-DONE SAVE. Фізично 2965 IMU starts у
60,013434025 с, max gap 42,01625 мс; REPORT має 2964 completed samples.
Усі 36 gaps понад 30 мс перетинають GO; кореляція не доводить причину.
LOAD=984‰ виміряний у S3; runtime shares з TASKS після додаткового S1 monitoring
не є S3-only CPU attribution. RTC max по AO: 61,706 / 11,872 / 11,258 /
33,761 / 3,619 мс; орієнтир <1 мс не витримано, durations включають preemption.

Повні відповіді на дроті: від кінця input line до кінця STATUS min 49,573 мс,
медіана 769,992 мс, max 1554,589 мс. Firmware admission max 35,552 мс — інша
величина. Нуль втрат не означає коротку повну відповідь під burst.
Запланована межа 35 SAVE перевищена одним уже поданим запитом. Це обмеження
зафіксовано; exact-35 CLI-check і firmware не змінювалися після вимірювання.

Controller native2, batch128/rebased origins, групування RX wake, короткий TXE,
CRC chunks, HAL clock та арифметика — явні фактори реалізації BSP/пріоритетів.
Порівняння не приписує весь виграш самому QP/C. Clock backsteps=1499 і defer=31657
залишені в raw evidence; поправки часу не оголошено нульовою похибкою.
Capture 267,083 с не підтверджує годину стабільності.

Джерела: build/wokwi-9824-vcd/{wire.json,wire-extra.json,evidence.json,uart.log};
історичні build/wokwi-{415,358,d366,385,0f18,2fdb,1b91}-vcd.
Тристороннє порівняння, trace, частотна межа та годинний soak
ще очікуються. Діагностичні профілі й програмне відновлення підтверджені
окремими captures нижче. Історичні ЛР4 результати ними не замінюються.

## Базові S1/S2 на src-9824e92b48cf

| Показник | S1 | S2 |
|---|---:|---:|
| Window, мкс | 60012946 | 60010695 |
| IMU samples / missed | 3000 / 0 | 3000 / 0 |
| IMU avg / max duration, мкс | 7791 / 8157 | 7505 / 9378 |
| IMU jitter min / max, мкс | -1001 / 1001 | -2226 / 3177 |
| IMU avg absolute jitter, мкс | 13 | 37 |
| NTC samples / missed | 60 / 0 | 60 / 0 |
| LOAD, ‰ | 625 | 661 |
| SAVE count / max duration, мкс | 0 / немає виміру | 5 / 906171 |
| RX dropped / ORE / sensor errors | 0 / 0 / 0 | 0 / 0 / 0 |
| MSP used / reserved, Б | 456 / 1024 | 456 / 1024 |

Після S2 виконано VERIFY без ручного SAVE: status=OK generation=5 records=0.
Кожен REPORT має END_REPORT і DONE; FATAL немає. Це підтверджує базову роботу
з нульовими пропусками в цих двох вікнах, але не годинну стабільність чи всі
часові цілі. Черги, pools і стеки після S2 містять історію також попереднього
S1 та monitoring; різниця LOAD фаз коректніша за глобальні TASK runtime shares.
Command/probe n=0 не вважається нульовою затримкою. Виправлення Backspace у
ручному вводі збережені в UART; усі завершені команди отримані рівно один раз.
Джерело: build/wokwi-9824-baseline-vcd/{wire.json,evidence.json,uart.log}.

## Програмні NACK/TIMEOUT на src-9824e92b48cf

По одній ін'єкції NACK і TIMEOUT на 3000 мс дали дві пари fault→recovered.
EVENT та RECORD збігаються за seq, часом, type і value, усі CRC OK:
NACK value=1, TIMEOUT value=2, recovery value=0. SAVE триває 873769 мкс,
VERIFY читає generation=1 records=4. FATAL, RX loss, ORE та LOST немає.
Один невідомий введений fault neck і відхилений неанглійський ввід збережено
в UART; виправлені команди виконані по одному разу.

Між fault/recovered EVENT 2971 мс для NACK та 3071 мс для TIMEOUT. Ці інтервали
включають навмисне утримання ін'єкції; їх не подають як release→recovery latency.
У mixed window 79474303 мкс: IMU n=3731, missed=240, sensor_errors=63;
NTC n=79/missed=0. Це сценарій із запланованими помилками та 100-мс retries,
а не новий healthy S1 або S3 benchmark. STATUS після ін'єкцій має mpu=OK;
STATUS усередині відмови тут не записаний. Фізичні SDA/SCL підтверджено нижче; програмні та фізичні captures зберігаються окремо.
Джерело: build/wokwi-9824-injection-vcd/{wire.json,evidence.json,uart.log}.

## Фізичні SDA BUS / SCL TIMEOUT

| Показник | SDA | SCL |
|---|---|---|
| MPU_FAULT / STATUS під затиском | value=3 / BUS | value=2 / TIMEOUT |
| Після відпускання | MPU_RECOVERED / OK | MPU_RECOVERED / OK |
| EVENT проти RECORD | 2 однакові, CRC OK | 2 однакові, CRC OK |
| UART loss / ORE / FATAL | 0 / 0 / немає | 0 / 0 / немає |
| Прямий запис затиснутої лінії | немає | SCL у D0 |
| Від release до наступного Sensor start | не виміряно | 77,2065 мс |
| Від release до першого Sensor completion | не виміряно | 93,561 мс |

SCL LOW від 16,44056505 до 31,80342025 с фізичного VCD. Після release є
215 rising edges до першого Sensor completion; наступний UART MPU_RECOVERED
та STATUS mpu=OK підтверджують повернення роботи. Без SDA це не повний decode
I2C payload. UART RECOVERED починає друкуватися через 106,946 мс після release;
це включає текстову чергу, тому не підміняє GPIO completion.

150 IMU request completions відбулися під SCL clamp, збігаючись із фінальними
sensor_errors=150. 149 повних інтервалів усередині LOW: min 4217,5 мкс,
median 4451,25 мкс, max 6371,175 мкс. Вони включають чергу, 2-мс deadline,
округлення tick і dispatch; це не точний електричний timeout сам по собі.
Точний момент накладання clamp може бути пізніший за останній falling edge,
якщо лінія вже була LOW; це також обмежує precision fault-onset latency.

Під обома відмовами STATUS має NTC OK, NTC n зростає між звітами, missed NTC=0.
Missed IMU включає навмисні помилки та 100-мс retries і не є новим healthy
S1/S2 benchmark. Нових SAVE/VERIFY у цих двох тестах не запитували.
У SCL capture ранній введений t стоїть перед LOAD, а ttasks відхиляється як
невідома команда; сирий UART збережено. Виправлений tasks виконано один раз.
Джерела: build/wokwi-9824-{sda,scl}-vcd. Відтворення фізичних інтервалів:
python3 tools/analyze_lr5_i2c_vcd.py capture.vcd --line SCL --output physical.json.

## Startup BUS і кільцевий журнал

Поточний normal image стартує із SDA LOW: SELFTEST MPU=BUS, NTC/Flash OK,
консоль готова; до release STARTUP first_imu_us=0, first_ntc_us=131584.
Після release з'являється MPU_RECOVERED, STATUS MPU=OK, перший успішний IMU
фіксується у 28134938 мкс MCU clock. За фізичним VCD SDA LOW від 0 до
28,114661275 с; release→наступний Sensor start 6,043475 мс,
release→перший completion 24,659225 мс. Це повний запит, не raw timeout.
275 GPIO completions до release включають початкову спробу; пізніший REPORT
sensor_errors=274 має іншу початкову межу метрик. Різницю не називають втратою.

Кришка дала 38 LID_OPEN, seq3…40. Разом із двома MPU подіями це 40 EVENT.
LOG містить рівно останні 32, seq9…40: кожен RECORD збігається з EVENT за
seq/time/type/value, CRC OK. Перезапис найстаріших восьми підтверджено.
SAVE триває 895050 мкс; VERIFY generation=1 records=32, фінально lid=CLOSED.
Це достатній wrap test для capacity32, але не твердження про 40 lid cycles.

Після recovery різниця між REPORT у 37673876 та 180057588 мкс:
7119 IMU completions за 142383712 мкс, missed і sensor_errors без приросту.
Це здоровий відрізок із lid/SAVE, а не S3 burst або годинний soak.
FATAL, RX loss, ORE, LOST нулі. Під час REPORT ранній v з наступного verify
передує SAVE; сирий UART збережено. Введений task відхилено, tasks виконано.
Джерело: build/wokwi-9824-startup-ring-vcd/{wire.json,physical.json,evidence.json,uart.log}.

## Скасування SAVE на normal target

Після generation1/records1 команда qp late дає OP_TIMEOUT cancelled=1 та
LATE_IGNORED. Наступний VERIFY читає generation1/records1, отже скасована
спроба не зробила generation2 активним. Звичайний SAVE після цього успішно
створює generation2/records1. Другий LID_OPEN виник пізніше; після нього
SAVE/VERIFY підтверджують generation3/records2. Саме ця хронологія є у VCD;
скасування зміненого payload із двома записами тут не стверджується.

Три успішні SAVE: 844827/883771/847369 мкс. У REPORT за 365026504 мкс:
18251 IMU, missed=0, sensor_errors=0, NTC365/missed0, LOAD699‰. Цей довгий
здоровий відрізок містить ручні затримки та SAVE і не підміняє timed S3 чи
годинний S2 soak. JITTER n менший за IMU STAT n, бо period20 перезапустив
JITTER після boot. Два LOG RECORD відповідають EVENT, усі CRC OK.
FATAL/RX/ORE/LOST нулі. Джерело: build/wokwi-9824-cancel-vcd.

Скасування та owner/mutex уже підтверджено на target; інші спеціальні профілі,
частота/tick, зіставлення ЛР3/4/5 і годинний soak залишаються наступними дослідами.

## Контрольне порівняння owner/mutex

| Метрика | Owner src-e43d6009427c | Mutex src-ba57d5bcdfde |
|---|---:|---:|
| Max request round trip, мкс | 3916 | 118901 |
| Max resource wait, мкс | 630 | 118263 |
| Reported missed | 0 | 4 |
| Logger wall, мкс | 128142 | 130707 |
| Logger physical GPIO busy, мкс | 128111,325 | 130676,375 |
| Alarm latency, мкс | 45095 | 126436 |
| Mutex native priority | — | 1 → 3 → 1 |
| Завершення / FATAL | DIAG_DONE / немає | DIAG_DONE / немає |

Це одна парна проба на тій самій діагностичній схемі; DIAG_DONE означає
20 завершень Sensor за умовою коду. Окремої GPIO траси кожного request немає.
SPI JEDEC client є діагностичним клієнтом спільної Flash; продуктовий MPU
використовує іншу I2C. Max wait та round trip можуть належати різним request.

У цій моделі owner обслуговує запити під час подійного очікування готовності
Logger. У mutex пріоритет успадковується правильно, але lock утримується
протягом усієї довгої операції. Нижча затримка не є твердженням про всі
реальні NOR або про чисту різницю QP/FreeRTOS. Підтримка JEDEC під час busy
є властивістю цієї моделі; висновок не переноситься без перевірки datasheet.
GPIO підтверджує близьку тривалість самого Logger, а не його queue wait.
Джерела: build/wokwi-{owner,mutex}-vcd, build/wokwi-resource-comparison.json.

## Короткі частини та довгий Logger RTC

| Метрика | Chunks src-c9f0d2b23d4b | Long RTC src-c82f692f7c90 |
|---|---:|---:|
| STEP workload у коді, мкс | 500 | 40000 |
| CANCEL_LATENCY під час роботи, мкс | 1147 | не вимірюється: handler уже в idle |
| STOP_LATENCY, мкс | 3124 | 36757 |
| CANCEL_IDLE, мкс | — | 41160 |
| Фізичний Logger busy pulse, мкс | 3757,725 | 40666,65 |
| Завершення / FATAL | DIAG_DONE / немає | DIAG_DONE / немає |

Controller програмно надсилає CANCEL через5мс. Preemption дозволяє поставити
подію в чергу Logger під час довгого RTC, але її handler не виконується до
повернення поточного RTC. У long-rtc робота40мс вже завершена до CANCEL_IDLE.
У chunks повернення після коротких STEP дозволяє прийняти CANCEL під час busy.

STOP_LATENCY обчислюється за producer timestamp CAPTURE_DONE, а не моментом
його отримання Controller. У chunks між заміром CANCEL_LATENCY і створенням
CAPTURE_DONE є say/logging, тому3124мкс не суперечить1147мкс handler latency.
GPIO записує повну роботу Logger; окремого GPIO моменту надсилання CANCEL немає.
Це одна проба для кожної моделі та різні кінцеві точки метрик, не pure CPU RTC.
Джерела: build/wokwi-{chunks,long-rtc}-vcd і build/wokwi-chunk-rtc-comparison.json.
Файл long-rts.vcd ідентифікований за embedded build як long-rtc; ім'я збережено
у provenance, повторне завантаження чи прогін через назву не потрібні.

## Переповнення queue/pool на target

| Case | Фактичний результат |
|---|---|
| queue-strict | FATAL qf_port/id630, END_FATAL |
| queue-margin | accepted3, rejected47, handled3, pool_free16, DIAG_DONE |
| pool-strict | FATAL qf_dyn/id630, END_FATAL |
| pool-margin | accepted1, rejected49, handled1, pool_free1, DIAG_DONE |

Обидва strict — очікувані негативні контроли, а не product regression.
Queue burst планує50ISR posts; strict зупиняється на assert, тому50завершених
спроб йому не приписують. Pool-strict виконує дві mandatory allocations
при одному блоці, а pool-margin робить50optional спроб. У margin лічильники
сходяться: accepted+rejected=50, handled=accepted. Після обробки єдиного
динамічного pool-margin event вільний блок повернувся: pool_free=1.
Queue-margin використовує статичний BENCH event і reserve1 в queue4;
pool_free16 підтверджує збереження окремого малого пулу, не його GC stress.
Кожен case має один run receipt та правильний embedded build. UART_FLOOD
відсутній у цій схемі; його початковий low не є runtime framing failure.
Джерела: build/wokwi-overflow-tests.json та відповідні build/wokwi-*-vcd.

## Блокувальні handlers, starvation та стек на target

| Case | Фактичний результат |
|---|---|
| logger-block | LOGGER_DONE 122341 мкс; ALARM_LATENCY 123224 мкс; DIAG_DONE |
| bus-block | max client round trip 12048 мкс, resource wait 5369 мкс, missed=0; DIAG_DONE |
| starve | window 100215 мкс, non-IDLE 100215 мкс; DIAG_DONE |
| stack | FATAL qp module=stack_overflow id=2; END_FATAL |

Кожен capture містить один run та очікуваний build. ALARM у logger-block
надруковано після DIAG_DONE: хвіст capture збережено. Bus-block додає 5 мс
blocking wait у Bus; RESOURCE_OWNER — загальна назва результату клієнта,
а не помилково вибрана owner-збірка. Точну конфігурацію задає build/DIAG_READY.
Starve — 100 мс самопостів Sensor. Busy визначено як window мінус облік IDLE,
до нього входять IRQ та ядро; чистий CPU час Sensor з цього числа не отримати.
Не стверджується, що всі нижчі AO одночасно були runnable. Малий стек Sensor
у stack навмисний; правильний hook і END_FATAL є очікуваним контролем.
Докази та межі: build/wokwi-block-starve-stack-tests.json і чотири build/wokwi-*-vcd.

## Controller chunks / RTC: фактичний зовнішній probe

| Метрика | Chunks | RTC, чистий trial 2 |
|---|---:|---:|
| PA6→PA9 stimulus delay, мкс | 5000 | 5000 |
| PA9→PA8 physical reaction, мкс | 1531,975 | 26942,275 |
| ISR→handler entry, мкс | 419 | 25908 |
| PA6 full work pulse, мкс | 40568,775 | 62405,125 |
| Чисті trial | 1 | 1 |
| Завершення / FATAL | DIAG_DONE / немає | DIAG_DONE / немає |

Chunks має return-to-dispatch після STEP 500 мкс; RTC обробляє probe після
завершення поточного 30 мс STEP. Controller RTC перевіряє 40 мс межу між
STEP і виконує два довгих STEP, тому сумарна робота близько 62 мс.
Це контрольована реакція на однаковий delay 5 мс після старту, а не твердження
про однаковий сумарний CPU workload. Фізична реакція у цій парі коротша
приблизно у 17,6 раза; один trial кожного не задає worst-case distribution.
PA8 перемикається після формування/подання тексту PROBE_LATENCY, тому
GPIO reaction та firmware ISR→handler entry — різні endpoints.

Перша RTC спроба мала ERROR: use English і не має clean CMD receipt;
diagnostic Actor все ж виконав retained run. Її фізична реакція 27122,05 мкс
збережена у provenance, але не використана у парній чистій оцінці. Точні
некоректні input bytes без UART_RX невідомі. У chunks backspace виправлення
збережені, отримано один правильний CMD received="run" без input error.
Попередній startup-only chunks capture збережено в
build/wokwi-controller-chunks-startup-only-vcd; він не підміняє новий run.
Джерела: build/wokwi-controller-probe-comparison.json та build/wokwi-controller-*-vcd.

## Відновлення після перерваного запису й software restart

Src-c6cbc023fde8 підтверджено в одному70,975066с capture. Перший SAVE/VERIFY
зберіг generation1/record1. Друга спроба записала32байти new generation2 з
header records2; commit лишився0xffffffff. Прошивка перейшла в startup та
вивела другий повний BOOT/CONSOLE_READY без FATAL. Наступний VERIFY знову1/1.

| Після restart, пряме читання MISO | Bank0 | Bank1 |
|---|---:|---:|
| Generation | 1 | 2 |
| Header record count | 1 | 2, незавершений payload |
| Snapshot CRC/commit | valid | invalid, commit erased |
| Вибір scanner | прийнятий | відхилений |

Startup і VERIFY кожен прочитали по792байти з обох банків, разом100READ
transactions; readback mismatches=0. Старий запис має власний CRC та
seq1/typeLID_OPEN/t_ms22170/value1. Дані після restart збігаються з попереднім
committed image. Час від кінця часткового PROGRAM до початку другого BOOT
UART108483,3мкс, до початку CONSOLE_READY UART427461,05мкс; ці endpoints
не є точним моментом виклику reset і повним завершенням UART рядків.

Це одна позиція interruption і software vector re-entry. Physical power
removal та SYSRESETREQ recovery цим результатом не доведені. Дві попередні
спроби з partial BOOT/FATAL збережені як failures; ручний restart усієї
симуляції перестворює custom NOR і не підміняє in-session recovery.
Джерело: build/wokwi-power-cut-soft-vcd/evidence.json та post-restart-scans.json.

## Фактичний tick200 S3 із postchecks

| Показник | Normal1000Гц | Tick200Гц |
|---|---:|---:|
| SAVE / status requests |36 /1440|35 /1400|
| IMU completed / missed |2964 /36|2965 /35|
| LOAD,‰ |984|908|
| Max abs IMU jitter,мкс |22017|23140|
| Max probe ISR→handler,мкс |29132|26448|
| Max full STATUS wire completion,мкс |1554589,025|1434068,175|
| Max SAVE duration,мкс |1638849|1486420|

Tick200 має1400/1400 повних відповідей,35успішних SAVE і VERIFY35/0 після DONE.
Tasks показує200Гц; min free stacks92/236/196/216/232/236байт. FATAL і RX/ORE/TX/LOST нулі.
Фізичний PA15:11919service brackets у S3, медіана start interval4999,9мкс,
max18905,9мкс; високий рівень2213759,05мкс(36,888‰вікна). Bracket може
обслуговувати кілька накопичених ticks, містити preemption і не включає IRQ prefix/suffix.
Це не чистий kernel CPU і не точний лічильник FreeRTOS ticks.

35 IMU gaps понад30мс кожен перетинають SAVE GO, який також запускає UART burst.
Максимальна фізична PA9→PA8 реакція26836,5мкс, firmware ISR→handler26448мкс;
endpoints відрізняються. Zero-missed timing requirement не виконано.
Зменшення LOAD на76‰ є спостереженням цієї пари, не чистим причинним ефектом
tick: у tick200 на один SAVE/burst менше. Повторних trials і годинної стабільності немає.
Глобальні TASKS/QSTAT після S3 включають подальший S1 monitoring; clock_backsteps4472,
defer15466 не приховуються. Два відхилені ручні вводи були поза S3, VERIFY виправлено.
Джерела: build/wokwi-tick200-s3-vcd та build/wokwi-tick200-comparison.json.

## Trace: відхилений capture і локальна поправка GPIO

Фактичний qp-trace.vcd,src-058489a2126d,114,3368с: повний S3 з36успішними SAVE,
1440відповідями STATUS, END_TASKS/QSTAT,без FATAL/RX/ORE/TX/LOST. REPORT має
IMU2964/missed36,LOAD970‰. VERIFY для цього trace не запитувався й відсутній.
Ці UART дані не є підтвердженням правильного GPIO trace.

Усі HIGH на AO_ID0/1/2 повертаються LOW у той самий VCD timestamp;
ненульових task intervals немає. BSRR word одночасно set selected ID bits
і reset усі три. Такий trace не дає duration/runtime даних; нуль інтервалів
не означає нульову роботу задач. Аналізатор тепер відхиляє flat/zero-width capture.

Ізольований tests/trace overlay замінює лише trace BSP translation unit на
disjoint set/reset masks. Current src-57f91baa1109:32744Б Flash,12272БRAM;
інші17image IDs/hashes незмінні.144реальних ARM switch calls з моделлю clock/GPIO
перевіряють IDs0..5, обидва стани PB1, обидва collision policies та збереження
решти GPIO. Старий image у negative control повторює reset-to-zero.
Це локальна encoding перевірка, не новий Wokwi timing/startup PASS.
Потрібен короткий новий trace; сам повний S3 повторювати не вимагається.
Докази: build/wokwi-trace-id-failure,trace-gpio-arm-validation.json,
trace-repair-preparation.json. Штатний build src-9824e92b48cf лишився незмінним.

## Виправлений trace підтверджено

qp-trace(1).vcd,src-57f91baa1109,124,4989215с:47928closed GPIO intervals,
усі IDs0..5, невідомих IDs немає. Початкові128407,25мкс до першої задачі
виключені зі зведення; останній незакритий span також не входить. Далі47927
інтервалів за весь capture, включно з S1 monitoring після S3. IRQ усередині
scheduled-task span входить у wall time, тому ці durations не є чистим CPU/RTC.
CSV та per-task summaries збережено в build/wokwi-trace-vcd.

Також завершено повний S3:1440STATUS receipts і повних responses,36SAVE OK,
IMU2964/missed36,LOAD973‰,kernel_tick_hz1000; FATAL/RX/ORE/TX/LOST нулі.
TASKS/QSTAT/DEFER повні. VERIFY не був частиною короткого trace завдання й не
записаний; автоматичні SAVE не підміняють незалежне читання Flash. UART_FLOOD
канал цієї схеми відсутній, тому незалежного декодування вхідних bytes немає.
Попередній непридатний GPIO capture збережено окремо. Усі18current profiles
тепер мають actual evidence у своїй області, але часові вимоги S3, частотна
межа, зіставлення ЛР3/4/5 та годинний soak залишаються відкритими.
Прошивки після цього capture не змінювалися.

## Частотний пошук: невдалий100Гц

Фактичний lr5-frequency.vcd,src-9824e92b48cf:period10 і s1 прийняті,
qf_dyn/id630 перед першим REPORT. UART RUN-first-bit→FATAL-first-bit60,01748525с.
Між кінцем RUN frame і початком FATAL5969IMU starts,5968closed pulses;
медіана між starts10098,75мкс,max19886,5мкс. Це UART-bounded window,
не MCU REPORT; missed/LOAD/n firmware тут невідомі. Останній IMU запит
залишається HIGH. З211,83932025с файлу останні130,7566155с — flat tail після FATAL.

По source assertion630 доведено невдале обов'язкове виділення події. З VCD
не визначено task ID чи номер обраного pool. Збіг із report boundary вказує
на можливий backlog під час форматування, але причину не оголошено доведеною.
50Гц — highest tested completed S1 withzero reported missed;100Гц — failed point,
не точна фізична межа.200/500/1000Гц не тестувалися. Методика ЛР3 п6.2.5
вимагає підвищення до порушення та атрибуції; ЛР5 п9.1 повторює цей дослід.

Окремий failure-context helper src-6104ccd6c160 має32748БFlash/12272БRAM,
без змін18основних images, pools/priorities/sample/event paths. Додано лише
ao та p1free у fatal output; startup duplicate text скорочено для32КіБ.
Локальна ARM перевірка реально вичерпує8блоків32Б, перевіряє margin0 NULL,
mandatory ninth allocation→qf_dyn630, IDs0..5 і повернення8блоків після GC.
Current AO є тестовим input; це не атрибуція оригінального Wokwi збою.
Докази: build/wokwi-frequency-10-failure-vcd,frequency-study.json,
frequency-probe/{image.json,arm-validation.json}. Helper Wokwi на той момент ще NOT_RUN; наступний повтор наведено нижче.

## Повтор100Гц: діагностична прошивка завершила S1

lr5-frequency(1).vcd містить src-6104ccd6c160, не штатну9824.
Повний REPORT за60011189мкс: IMU5944,missed56,avg7560/max9115мкс,
IMU jitter max8885мкс,avg_abs784мкс; NTC60,missed0; LOAD969‰.
END_REPORT/DONE присутні, FATAL/sensor_errors/RXdrop/ORE відсутні.
GPIO:5944закриті IMU brackets у UART-bounded вікні59,995528194с;
gap median10155,25/max18884,5мкс. Вікно не є точною MCU REPORT межею.
Паузи/тривалість GPIO не дорівнюють чистому CPU. Кернел-service brackets
мають median gap1000мкс; не підміняють точну кількість ticks.
Подальші сигнали тривають до798с, але це monitoringS1 на10мс, не годиннийS2.

Діагностичний ELF відрізняється startup/fatal instrumentation; початковий
qf_dyn630 не повторився, тому ao/p1free не надруковані і причинний
allocator bottleneck лишається невідомим. Це не підтвердження виправлення.
Порушена вимога IMU missed0 на100Гц; точна межа не встановлена.
Штатна50Гц zero-missed точка збережена окремо.18основних images незмінні.
Докази: build/wokwi-frequency-probe-10-vcd/evidence.json; оригінальна
невдача збережена в wokwi-frequency-10-failure-vcd.5/2/1мс не проганяли.

Наступний план:3600симуляційних секунд S2 штатної50Гц із тією самою
NOR instance до post-DONE VERIFY/log/status/tasks/qstat. Заміна fixture
лише зменшує кількість записуваних каналів; soak-preparation.json є планом,
а не фактичним доказом годинної стабільності чи persistence.

## Годинний S2 штатної збірки

Фактичний lr5-soak.vcd, src-9824e92b48cf: один BOOT/CONSOLE_READY,
RUN S2 seconds=3600, повний REPORT/END_REPORT/DONE. Вікно 3600000998 мкс:
IMU n=180000, avg=7436/max=10308 мкс, missed=0; NTC n=3600, missed=0.
IMU jitter min=−4124/max=4058/avg_abs=54 мкс; LOAD=663‰.
359 послідовних автоматичних SAVE generation=1…359, усі status=OK;
storage avg=851556/max=884311 мкс. Після DONE без перезапуску чи нового
SAVE незалежний VERIFY прочитав generation=359 records=0 status=OK.
LOG count=0, STATUS здоровий; усі 6 TASK, 5 QUEUE, 4 POOL, END_QSTAT/DEFER
наявні. FATAL, sensor_errors, RX dropped/ORE, TX dropped і LOST — нулі.

Окремий GPIO доказ: 180000 стартів IMU у UART-bounded вікні
3599,919061 с; median gap=19999,5 мкс, min/max=15875,5/24057,5 мкс.
359 закритих LONG_TASK pulses. UART boundary не є точним MCU phase start;
GPIO SAVE та software duration мають різні endpoints, це не чистий CPU.

Повний VCD триває 4609,941565 с. VERIFY починається приблизно через
961,49 с після DONE; NOR instance збережений. TASKS/QSTAT — cumulative
за весь uptime: stack min free 92…236 Б, pool free 8/2/3/1 (поточний TX
тримає один TextEvt), queue peaks 1/2/2/4/1. Це не доказ universal HWM
або повної відсутності ресурсних дефектів в усіх сценаріях.

STATUS timestamps монотонні, останній 4597080941 мкс; OS_COUNTS
at_us=4601258645, тобто uint64 значення пройшли 2^32 мкс під час monitoring.
Не тестували forced HAL32 milliseconds wrap або SAVE, що перетинає цю
межу. clock_backsteps=15957 означає clamped candidates, не ідеальний raw
clock. Max RTC Logger=41833 мкс збережено як wall time, не CPU чи <1мс PASS.

Один ERROR use English до RUN збережено; timed S2 input errors=0.
Дві decoder framing позначки — initial LOW при t=0 та exporter LOW на
точному EOF; повний END_QSTAT/DEFER закінчився майже за 5 с до EOF.
Докази: build/wokwi-9824-soak-vcd. Годинний QP S2 закрито в цій області;
зіставлення з ЛР3/4 і порушення S3 не підміняються його успіхом.
