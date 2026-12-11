# Розділення шляхів маскування переривань

## Фактичний результат 20261130-010952

Ізольований образ mask-8614a4de7e27 без FreeRTOS завершився в Wokwi API 1.0.0-20261126-gb061761c. SHA-256 BIN, HEX та ELF у metadata збігаються з точними файлами образу. Сирий UART, CLI log, VCD, metadata та reference ELF збережені в metrics/mask-probe-20261130-010952.

Із36 mask cases26 виконали UART або PendSV handler при PRIMASK=1. Це стосується обох Thread stack modes і всіх перевірених рівнів пріоритету. Інші10 випадків — програмний SysTick при CTRL=0: входу не було навіть після зняття маски. Вони не є доказом проходження SysTick під маскою. У nested matrix пройшли4 випадки UART1/PendSV3; ще2 зафіксували вхід вищого PendSV під маскою;6 SysTick cases не отримали цільового handler.

За [CMSIS Core Register Access](https://arm-software.github.io/CMSIS_6/main/Core/group__Core__Register__gr.html) PRIMASK має блокувати активацію configurable exceptions. Фактична поведінка ізольованого тесту суперечить цій умові. Проте в першому тесті CPSID і наступний MSR PRIMASK=1 виконувалися разом. Висновку, що саме окрема інструкція CPSID або MSR несправна, з цього результату зробити не можна. Також не встановлено, чи саме ця невідповідність спричинила кожну попередню відмову ЛР4.

## Діагностика paths-v1

Новий незалежний образ **paths-28cd34c92b17**, kernel=NONE, зберігає попередній probe і всі штатні прошивки. Його48 PATH cases — чотири джерела × три способи встановлення маски × два способи зняття × два Thread stack modes.

| Вимір | Варіанти |
|---|---|
| Джерело | UART software pending; UART hardware TXE; PendSV; фізичний SysTick overflow |
| Встановлення маски | тільки CPSID; тільки MSR PRIMASK=1; CPSID та MSR-відновлення1 |
| Зняття маски | CPSIE; MSR PRIMASK=0 |
| Thread stack | MSP; окремий PSP768 Б |

Для кожного випадку записуються PRIMASK до/після очікування, CONTROL та Thread/handler IPSR. CPS-only branch перевірена в ARM disassembly: MSR PRIMASK=1 у ній немає. На відміну від першого probe, SysTick запускається фізично через LOAD/VAL/CTRL, а overflow підтверджується COUNTFLAG або фактичним handler. Джерело зупиняється при першому вході. Обмежені очікування не можуть зависнути назавжди.

Вісім GATE cases перевіряють NVIC ICER/ISER для UART software/hardware й невикористаного TIM17 software IRQ, а також CTRL.TICKINT для фізичного SysTick. PRIMASK у цих випадках0. Таймерний gate чекає нового overflow після увімкнення TICKINT, не покладаючись на PENDSTSET.

Два GUARD cases перевіряють мінімальний захист PendSV handler: при PRIMASK=1 він лише записує факт відкладення, а корисна дія допускається після зняття маски та повторного pending. Це перевірка одного будівельного блоку, не готовий порт FreeRTOS.

## Межі перевірки

ARM GCC13.3.Rel1, Os без LTO; статичний Flash5372/32768 Б, RAM1632/12288 Б, включно з PSP768 Б та MSP768 Б. Це не вимір stack high-water. Вектори PendSV14, SysTick15, TIM17=38 і USART2=44 звіряються з ELF. Шість штатних FreeRTOS варіантів, source tree firmware і контрольні Lab3 образи не змінюються.

П'ять host models виконують точні production case/ISR functions: коректна архітектура, порушена маска, окремо порушені CPS і MSR, порушені IRQ gates. Вони розрізняють0/48/16/32 PATH failures та8 GATE failures відповідно. Усі це HOST_MODEL_NOT_MCU. Одинадцять runner mocks перевіряють повний і негативний діагностичний результат, відсутній PSP, дублікати, неправдивий PASS, старий build, неправильний clock, відсутній terminator та API1006; у кожному випадку початковий wokwi.toml повертається й ZIP зберігається.

Runner приймає повну негативну матрицю як CAPTURED, але ніколи не як Lab4 PASS. Він перераховує case results із числових полів, звіряє всі58 унікальних координат та summaries. Metadata завжди містить kernel=NONE і lab4_baseline_pass=false, зокрема при ранньому transport failure. Стан основної ЛР4 лишається незавершеним: потрібні стабільний S2 і решта повних вимірювань.

Відтворення збірки: make mask-paths. Запуск: Run-LR4.ps1 -Case mask-paths. Штатний firmware не перезбирається; після тесту відновлюється попередній config. Фактичної Wokwi матриці paths-v1 на момент пакування ще немає.
