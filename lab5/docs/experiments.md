# Досліди

Кожен case має свій image/hash у manifest; main прошивка не змінюється.
У shared-SPI досліді Sensor є **діагностичним** JEDEC-клієнтом NOR.
У штатному продукті MPU I2C і NOR SPI — різні ресурси. Тестовий сектор0x7FC000
не перетинається з двома банками знімків. Resource дослід — окреме контрольоване
навантаження, не повний продуктовий60с S3. Продуктовий S3 вимірюється окремо.

| Case | Вплив / потрібний доказ |
|---|---|
| owner | Bus володіє SPI, Logger чекає WIP подіями; Sensor20запитів, medium Console2 зайнята40мс; RESOURCE_OWNER a=max round-trip,b=max queue wait,c=missed |
| mutex | Logger1 тримає mutex через Flash; RESOURCE_MUTEX та MUTEX_PI base1,inherited_max3,after_release1 |
| logger-block | Logger чекає WIP з vTaskDelay в handler; ALARM_LATENCY a=мкс після очікування |
| bus-block | Bus додає blocking wait5мс; той самий resource test |
| chunks / long-rtc | C40мс частинами500мкс або одним RTC; CANCEL через5мс; CANCEL_LATENCY,STOP_LATENCY/CANCEL_IDLE |
| controller-chunks / controller-rtc | Controller частинами500мкс або RTC30мс; зовнішній lr5-auto-probe подає PA9 rising через 5 мс від PA6 HIGH; PROBE_LATENCY та GPIO |
| queue-strict | ISR50posts,queue4,без margin; очікується qf_port id630,END_FATAL |
| queue-margin | Той самий burst,margin1; accepted3,lost47,handled3; продовження роботи |
| pool-strict | Pool1block, друга Q_NEW; qf_dyn id630,END_FATAL |
| pool-margin | ISR50 optional allocations; accepted1,lost49,handled1,pool_free1 після GC |
| starve | Sensor3 self-post100мс; STARVATION a=window,b=window-minus-IDLE; облік busy включає IRQ/kernel |
| stack | Окремий Sensor64words і guard; FATAL qp module=stack_overflow |
| late | Main SAVE, timeout5мс, token CANCEL, LATE_IGNORED, verify старого покоління, новий SAVE2 |

Негативні contracts черги/пулу відтворено реальним QP/FreeRTOS POSIX.
Інші host runs перевіряють функціональне завершення, не STM32 durations.
Stack hook не підтверджується pthread stack — потрібен Wokwi target case.
Неочікуваний module/id не рахується успіхом тільки тому, що з'явився FATAL.

CompareFaults: фізичні SDA BUS/SCL TIMEOUT та startup-bus, три невдачі,
MPU_FAULT/MPU_RECOVERED, живі NTC/lid. Recovery latency рахується від фізичного
звільнення лінії у VCD, не від абсолютного first_imu timestamp.

Tick200 змінює kernel tick1000→200Гц; SysTick64 залишається1мс, QTimeEvt
округлюються до5мс. Зі штатним S3 порівнюють reaction/missed/tick_body/LOAD,
фізичний UART_FLOOD лишається тим самим.

Power-cut: після першої payload частини generation2 виконується програмний
перехід через reset vector; NOR instance лишається в тому самому запуску Wokwi.
Другий BOOT і verify gen1 records1 підтверджені actual capture нижче.
Попередні спроби NVIC_SystemReset не завершили відновлення. Поточний дослід
не підтверджує AIRCR reset чи фізичне вимкнення всього стенда. Stop/Start Wokwi
може перестворити custom-chip memory; таку поведінку не видають за збереження NOR.
Host окремо перевіряє793 torn prefixes та6336 single-bit corruptions.

Після кожного case зберігаються сирі UART/VCD/CLI/metadata і ZIP.
Runtime success, вимога PRD та відсутність втрачених подій — різні перевірки.

## Фактичний normal cancel

build/wokwi-9824-cancel-vcd підтверджує OP_TIMEOUT, LATE_IGNORED, збереження
старого generation1/records1 та наступні успішні generations2/3. На момент
скасування обидва snapshots мали один запис; пізніша generation3 містить два.
365-секундний REPORT має missed=0, sensor_errors=0 та три успішні SAVE.
Інші діагностичні profiles не вважаються виміряними через цей normal capture.

## Фактичні owner/mutex

Обидва diagnostic images завершилися DIAG_DONE без FATAL. Owner max wait630мкс,
max round trip3916мкс, missed0; mutex118263/118901мкс, missed4. PI1→3→1 працює.
Одна парна проба; дані та межі застосування у build/wokwi-resource-comparison.json.
Цей результат стосується лише двох зазначених profiles.

## Фактичні chunks / long-rtc

Обидві збірки завершилися DIAG_DONE без FATAL. STOP_LATENCY3124/36757мкс;
chunks активний CANCEL1147мкс, long-rtc CANCEL_IDLE41160мкс після завершення.
Фізична робота Logger3757,725/40666,65мкс. Відмінні endpoints і домен однієї
проби описані в build/wokwi-chunk-rtc-comparison.json. Це не normal qp late.
Ці два captures додаються до виміряних profiles без перенесення їхніх результатів на інші збірки.

## Фактичні overflow contracts

Усі4прогони queue/pool підтвердили точний очікуваний контракт. Strict:
qf_port/id630 та qf_dyn/id630, END_FATAL. Margins:3/47/3 та1/49/1/free1,
DIAG_DONE. Динамічний блок pool-margin повернувся після обробки. Raw data та
семантика50ISR posts проти2mandatory pool allocations — build/wokwi-overflow-tests.json.
Актуальний список виміряних profiles наведено в build/validation-summary.json.

## Фактичні blocking / starvation / stack

Logger-block, bus-block, starve завершилися; stack очікувано спрацював
stack_overflow/id2. Logger alarm 123224 мкс, bus resource wait 5369 мкс,
starve window та non-IDLE 100215 мкс. Це один прогін кожного case.
Ці чотири captures додаються до виміряних profiles. Повний UART,
ідентичність образів, вихідні VCD hashes та семантика вимірів збережені в
build/wokwi-block-starve-stack-tests.json і відповідних evidence.json.

## Автоматичний probe для Controller

tests/diagrams/qp-auto-probe.json замінює ручний probe генератором
tests/chips/lr5-auto-probe.chip.wasm. PA6/LONG_TASK є входом GO; через
5000 мкс від його зростання OUT/PA9 стає HIGH. Коли GO падає, таймер
скасовується, OUT повертається LOW. Наступне run може подати новий фронт.
Це правильна полярність для GPIO_MODE_IT_RISING у BSP. За один workload
подається один фронт, без UART flood. Початок затримки прив'язаний до
фізичного PA6, а не до реального часу введення Enter.

Controller chunks має окремі STEP близько 500 мкс до загальної межі 40 мс.
Controller RTC робить 30 мс у STEP і перевіряє межу 40 мс між STEP: можливі
два довгі STEP, тому сумарну роботу не слід називати рівно 30 мс.
PROBE_LATENCY відраховано від ISR timestamp до handler entry; REACT/PA8
перемикається після форматування/подання цього рядка, тому GPIO endpoint інший.
Генератор пройшов локальну перевірку готового WASM/ABI. Подальші RTC та chunks captures підтвердили зовнішній фронт 5000 мкс в обох profiles. Код MCU та його build IDs не змінено.

## Фактичний Controller probe: обидва profiles виміряні

Один чистий trial кожного: PA9→PA8 chunks 1531,975 мкс та RTC 26942,275 мкс;
ISR→handler 419 / 25908 мкс. Обидва DIAG_DONE, без FATAL. GO→EVENT рівно
5000 мкс у кожному. Full work pulses 40568,775 / 62405,125 мкс різняться
через 500 мкс STEP проти двох 30 мс STEP з перевіркою порога між ними.
RTC input-error trial 1 виключено; початковий неповний chunks capture
збережено окремо.
Докази та межі: build/wokwi-controller-probe-comparison.json.

## Power-cut: два incomplete attempts та software restart

Обидва actual captures src-25674315d29d/src-b1fe22a10450 мають valid old bank
generation1/record1 і новий payload32 байти generation2/records2 без commit.
Після нього є частковий BOOT/FATAL, але немає post-reset NOR-read/verify.
Окремий0/0 отримано після повідомленого ручного restart Wokwi; це інший
стан instance, не виміряний recovery у попередньому capture.

Нова tests/powercut/reset.c реалізує software vector re-entry. Вона очищає
SysTick/NVIC/core pending, завантажує MSP з вектора, задає CONTROL0/PSP0 та
переходить у реальний Reset_Handler зі звичайною boot mask. Це не апаратний
reset усіх периферій, не SYSRESETREQ і не power removal. Driver startup
виконується заново, external NOR instance не перестворюється цим кодом.
Адаптер додається лише до power-cut; його чотири source assets входять до
build identity цього profile. Інші17 image hashes/IDs лишилися ті самі.
Частину дубльованих console banner fields скорочено для Flash32КіБ;
baud115200, echo, commands та версії kernel/framework збережені в конфігурації.

tools/test_powercut_reset_arm.py виконує реальний Logger branch до Reset_Handler
і HAL_InitTick setup, перевіряє bootstrap .data/BSS та стан стеків. Окрема
модель retained CONTROL2 показує можливе перекриття thread/IRQ stacks;
це заданий локальний сценарій, а не виміряне значення Wokwi CONTROL.
Попередня перевірка лише MMIO order не покривала цей startup path.
Жодна локальна перевірка не є target recovery PASS; потрібний новий VCD.

## Фактичне software recovery

Подальший actual power-cut-soft.vcd підтвердив old committed generation1/record1
після software vector re-entry. Два повних post-restart scans читають обидва
банки й відхиляють torn generation2 без commit. Прямі MISO дані, record CRC,
дві готовності console та відсутність FATAL записані у build/wokwi-power-cut-soft-vcd.
Це target proof цього software mode, не апаратного reset чи physical power loss.
Після software recovery було16вимірянихprofiles. Підготовлені
tests/diagrams/tick200-s3.json та підписи qp-trace.json; ARM images не змінено.

## Tick200: повний S3 та post-run перевірка

Новий tick200-s3(1).vcd містить повний S3 і незалежний post-DONE VERIFY35/0,
LOG_END, STATUS OK, END_TASKS із kernel_tick_hz200, END_QSTAT і DEFER Logger.
1400/1400 STATUS,35SAVE,без FATAL/втрат UART; IMU2965/missed35, LOAD908‰.
Перший tick200-s3.vcd теж мав повний S3, але без postchecks; він збережений
як неповний evidence і не підміняє другий capture. Тепер17imagesвиміряно,
trace лишається єдиним невиміряним image. Firmware images не змінювалися.
Сумарне навантаження35burst проти36у normal відрізняється; часові межі
й частотна/тристороння/годинна перевірки не закриті фактом цього завершення.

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
