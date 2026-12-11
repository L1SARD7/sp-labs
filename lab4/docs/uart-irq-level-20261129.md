# Переривання UART після перевірки S2

> Оновлено за 20261130-000734: Smoke cd904 PASS, S2 дав generic assert до старту. UART priority1 не усунув нестабільність. [Наступна діагностика](assert-address-20261130.md).

## Фактичні дані 20261129-235041

Прошивка **src-33260437f957**, CLI 0.29.1, API 1.0.0-20261126-gb061761c. BIN/HEX/ELF SHA256 обох тестів відповідають перевіреному manifest. Точний попередній RTOS ELF та старий control66f04 збережено поряд із сирими даними в metrics/checks2-20261129-235041.

Smoke завершився й пройшов валідацію: 8 команд рівно по одному разу, RX 59 Б, dropped=0, ORE=0, SAVE1 і verify1, шість задач. Фактичний MSP high-water 576/768 Б стосується лише цього старого Smoke.

S2 відпрацював вимірювальне вікно 60000830 мкс. Перед зупинкою надруковано IMU n=3000, missed=0, jitter -365…391 мкс, avg_abs=15 мкс; lid n=30001; п'ять SAVE зі статусом OK, generation1…5, duration 960017…963841 мкс. Це часткові виміряні дані, не завершений benchmark: під час REPORT після LOAD стався FATAL. END_REPORT, DONE, verify і END_TASKS відсутні, exit42. Повний S2 — **FAIL**.

```text
FATAL ready prior=4294902017 now=3
```

prior = 0xffff0101: прочитаний bitmap1, PRIMASK1, сирі байти PendSV/SysTick = ff/ff. now=3: поточний bitmap3, обраний priority0 (IDLE), тоді як фактичний Ready-list priority1 непорожній. Видно зміну кешу навколо вибору; конкретний ISR/інструкцію ініціації цей запис не визначає.

Assembly точного ELF між читанням bitmap і незалежним guard не викликає функцій для нормальної непорожньої черги й не знімає PRIMASK. Це звужує дослідження до асинхронної зміни навколо вибору, але не є самостійним доказом дефекту моделі Wokwi або помилки лише одного IRQ.

## Контрольована зміна

Кандидат RTOS **src-cd9041a15d14**, парний super-loop control **src-f2cb7f731d7e** задають USART1/2 priority1 замість0. Інші IRQ не змінені: EXTI1; RTOS SysTick/PendSV — найнижчий рівень стандартного порту, control SysTick1. Після старту RTOS UART залишається вище тіку. На фізичному Cortex-M0+ PRIMASK має маскувати всі конфігуровані IRQ, зокрема priority0: уникнення0 тут є перевірюваною гіпотезою взаємодії в цьому прогоні, а не правилом «priority0 не можна використовувати».

Архітектурна семантика: [Arm CMSIS Core Register Access](https://arm-software.github.io/CMSIS_6/main/Core/group__Core__Register__gr.html). Реалізацію CPU саме для STM32C031 у цьому Wokwi API не встановлено. Приписувати їй код іншої моделі чи оголошувати симулятор причиною без додаткового доказу не можна.

Software selector, independent Ready-list guard, PRIMASK guard, задачі, черги, стеки, обробка RDR/TC, COUNTFLAG clock і device drivers залишені. Для вміщення діагностики у реальні 32 КБ скорочено лише приклади параметрів у HELP; імена команд, їхні аргументи й виконання залишені. Повні приклади є у README_UA.md.

Runner тепер декодує FATAL ready у primary JSON кожного FreeRTOS тесту, включно з S2. Готовий рядок не запускає окремого GDB-повтору; тест лишається FAIL. Автоматичний повтор для іншого Smoke FATAL збережено.

## Перевірка та наступна межа

Усі шість ARM-варіантів зібрано. Normal/tick100 — Flash32764/32768 Б, RAM12288/12288 Б разом із незміненим MSP768 Б. Control — Flash24004 Б, RAM7440 Б. Нових runtime high-water чи Wokwi PASS для цих source IDs ще немає.

Host-перевірки продуктового виконання зі справжнім POSIX FreeRTOS, snapshot, UART RX/TC/clock, timer setup, незалежного Ready-guard, PI, queue й starvation пройшли. П'ять mock-випадків runner перевірили збереження первинного FAIL, відновлення конфігурації, ZIP, обидва шляхи GDB, API-помилку без повтору та in-band діагностику і для Smoke, і для S2. Ці перевірки не підміняють Wokwi.

Далі CheckS2: успішний Smoke і завершений 60-секундний S2 з END_REPORT, DONE, verify5, шістьма задачами, lid progress і нульовими UART втратами. При невдачі потрібний загальний RESULTS_ZIP. Сам успіх одного тесту не доводить усунення всіх часових збоїв; парні S1–S3 та інші досліди виконуються вже після цієї перевірки.
