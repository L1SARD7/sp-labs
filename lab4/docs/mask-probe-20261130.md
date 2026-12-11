# Ізольована перевірка маскування та вкладеності IRQ

Фактичний запуск20261130-010952 завершився.26 UART/PendSV cases увійшли під PRIMASK=1;10 software SysTick cases при CTRL=0 не отримали handler. SHA-256 збігаються з цим образом. Сирі дані та reference ELF у metrics/mask-probe-20261130-010952. [Аналіз і розділення CPS/MSR](mask-paths-20261130.md). Решта цього документа описує початковий протокол; нижчі згадки про очікування результату стосуються стану до цього запуску.

## Відмова20261130-003646

Src-b6c789797487 не почав S2. Return PC0x08005dc7, BL0x08005dc2 належать vPortExitCritical: configASSERT(ulCriticalNesting), port.c:803. Спрацювала перевірка ненульового лічильника критичних секцій перед виходом. PC сам по собі не встановлює, чи причина в незбалансованих викликах, небажаному перемиканні, IRQ або пошкодженні пам'яті. Первинних регістрів і SRAM саме цього стану немає. Сирі дані та точний ELF збережені в metrics/baseline-20261130-003646.

S2 лишається невиконаним; прямий перегляд Ready-list ще не дав стабільного прогону. Основна src-b6c789797487, усі6 варіантів, контрольні образи та firmware sources у цьому оновленні не змінені побайтно. Додано окремий образ **mask-8614a4de7e27, kernel=NONE**, а не нове виправлення продукту.

## Тест маски:36 випадків

UART software pending, UART hardware TXE, PendSV і SysTick software pending перевіряються для priorities0…3. Окремо PendSV/SysTick отримують сирий байт ff, як стандартний порт. Повна матриця виконується в Thread/MSP і Thread/PSP:36 випадків. Перед TXE case очікується TC, щоб IRQ source був активний ще під маскою.

Виконуються CPSID I, читання та відновлення PRIMASK через MSR, pending, DSB/ISB та128 кроків очікування. Потім маска знімається через MSR; в інших шляхах застосовано CPSIE I. Очікуємо PRIMASK1,0 входів ISR під маскою,1 після зняття, handler PRIMASK0 і правильний IPSR. Відновлення PRIMASK1 перевіряється також у UART ISR.

## Тест вкладеності:12 випадків

UART ISR під маскою ставить pending PendSV або SysTick, знімає маску та перевіряє, чи виконався цільовий ISR до повернення UART. Для кожної цілі є три конфігурації: UART1/target3 із CMSIS byte c0; UART1/target3 із raw ff; UART3/target1. Нижчий target має чекати завершення UART, вищий має виконатися після зняття маски ще всередині UART. Обидва stack modes дають12 випадків. UART після вкладеного ISR має знову читати IPSR44.

Немає FreeRTOS, task queues, recorder або його IRQ callbacks. ISR виконує лічильники й прості перевірки. Naked PSP wrapper зберігає MSP та повертає CONTROL; vector slots і ARM assembly перевірені локально. Архітектурна основа: [Arm Cortex-M0+ Devices Generic User Guide](https://documentation-service.arm.com/static/5f04aadfdbdee951c1cdc957?token=), PRIMASK та exception priority. Реальний результат Wokwi ще потрібний.

Навіть позитивний ізольований тест не доводить правильність усієї інтеграції kernel/IRQ/PSP. Негативний рядок теж аналізується за всіма полями, без автоматичного оголошення першопричини або дефекту симулятора.

## Вивід і класифікація

```text
MASK_PROBE build=mask-8614a4de7e27 kernel=NONE domain=Wokwi
MASK_CASE ...
NEST_CASE ...
MASK_SUMMARY cases=36 failed=...
NEST_SUMMARY cases=12 failed=...
END_MASK_PROBE
```

Runner вимагає36 унікальних mask координат та12 унікальних nesting координат, обидва стеки, правильні build/clock,0 невдалих випадків і marker. Role=architecture-probe, kernel=NONE, lab4_baseline_pass=false. При помилці чи API1006 дані й ZIP збережені, початковий wokwi.toml відновлюється. Цей тест не зараховується як S2 або завершена ЛР4.

## Локальна перевірка

ARM GCC13.3.Rel1, Os без LTO для ізольованого образу. Flash4796/32768 Б, RAM1648/12288 Б із PSP768 Б та MSP768 Б. Це статичні резерви, не runtime high-water. Probe ID враховує джерела, startup/linker, build script і vendor headers. Відмінність оптимізації від основного Oz/LTO явна й обмежує перенос висновків.

Точні production case/ISR функції пройшли host-model перевірку на правильній моделі та трьох навмисно зламаних моделях: IRQ проходить під маскою, неправильний порядок пріоритетів, MSR не зберігає маску. Це перевірка діагностики, не Wokwi або MCU результат. Вісім runner mocks підтвердили правильне прийняття36+12 випадків, відхилення порушеної маски/вкладеності, відсутності PSP, неправильних build/clock, відсутнього marker та API failure. Основні виконувані файли й firmware sources звірені з попереднім пакетом.

Запуск: Run-LR4.ps1 -Case mask-probe. Для відтворення збірки є make mask-probe. Потрібний загальний RESULTS_ZIP незалежно від result. За ним можна звузити причину критичного assert.
