# UART priority / SysTick wrap ownership, 29.11.2026

## Фактичний результат 20261129-201210

Smoke на src-56db493d9ab3 — FAIL. Усі шість TASK, END_TASKS і END_REPORT є,
FATAL немає. На вході UART у VCD декодовано всі 59 байтів, але апаратний
лічильник читань RDR у MEM дає 58. save стало sav, тому збереження не виконано:
COUNTS saves=0, STAT storage n=0. verify надійшло повністю, проте SAVED generation=0
не підтверджує перевірку запланованого нового знімка.

Рамка e у save починається на VCD 1117583.575 мкс; наступний CR — 1117670.450.
Видима частина kernel tick: 1117687.825..1117752.875 мкс, тобто 65.05 мкс.
До/після цієї GPIO-ділянки є ще облік IRQ; повну тривалість маскування PRIMASK
та читання RDR ці канали не показують. Збіг у часі підтримує гіпотезу затримки
обслуговування UART, але не доводить помилки симулятора або точного місця втрати.
UART TX має 3300 байтів; serial-log 3298, відрізняються лише CR/LF після END_REPORT.
Джерела, SHA256 та декодування: docs/metrics/smoke-failed-20261129/20261129-201210/.

## Новий кандидат

- USART1/2 тепер мають пріоритет 0; SysTick і EXTI — 1, PendSV — 3.
  UART може витісняти немасковану частину SysTick. Це M0+ / ARM_CM0 з PRIMASK,
  тому критичні ділянки ядра й далі маскують і UART; гарантії нульової затримки немає.
- Саме підвищення UART було б недостатнім для коректності старого SysTick64:
  читач міг би потрапити в активний SysTick до або посеред оновлення 64-бітної епохи.
  Тепер metrics_now_us і metrics_tick спільно споживають COUNTFLAG під PRIMASK.
  Перший, хто побачив переповнення, додає 1000 мкс; другий не додає вдруге.
  Читання CTRL очищає COUNTFLAG незалежно від pending/active стану винятку.
- VAL знімається перед CTRL; при встановленому COUNTFLAG VAL читається знову.
  Так враховано переповнення між першим VAL і CTRL. При переповненні після CTRL
  старий знімок лишається валідним, прапорець обробить наступний читач.
  Для VAL=0 враховано один core cycle перед reload, без хибного стрибка на 999 мкс.
- Як і раніше, один COUNTFLAG не відновлює кількість двох чи більше переповнень
  без обслуговування. Алгоритм потребує не більш як одного неврахованого
  переповнення між читаннями; довге глобальне маскування не стає безпечним від зміни пріоритетів.
- Той самий алгоритм часу і рівні IRQ встановлено в paired lab3-control.
  Архівний a446 не змінено. Ін'єкція залишається пакетною 115200; 59 байтів,
  усі вісім правильних CMD, rx_dropped/rx_ore=0 лишаються умовами Smoke.
- Перевірка save/verify тепер вимагає SAVE generation=1, SAVED generation=1 records=0
  та COUNTS saves=1. Порожнє generation=0 не може замінити успішний запис.
- RX-буфер, task stacks, kernel, GPIO I2C і продуктова логіка не змінені цим update.

Першоджерела: [ARM SysTick](https://support.arm.com/documentation/dui0497/latest/cortex-m0-peripherals/optional-system-timer--systick),
[FreeRTOS M0 priorities](https://forums.freertos.org/t/cortex-m0-how-to-choose-correct-interrupt-priorities/13677).
У поточному незміненому ARM_CM0 port.c функції mask/restore серіалізують виклики
ядра через PRIMASK. BASEPRI-обмеження портів M3/M4 сюди не переносяться.

## Перевірки та межі

Усі шість ARM builds зібрано GCC 13.3.Rel1: normal src-be57aaa07b33 і paired control src-66f04bf11699.
Штатні Flash 32752 /32768 Б;
RAM з усіма статичними стеками та MSP 12280 /12288 Б.
Резерви стеків не збільшено; мінімальний вільний MSP/стек задач треба перевірити
у фактичному запуску з вкладеним UART IRQ. Значення 568 Б MSP належить попередньому build.

Host register-model компілює фактичні clock/RX/TC функції. Перевірено всі 48000
значень лічильника, COUNTFLAG set/clear, PRIMASK 0/1 і епохи біля 32/64-бітних меж;
переповнення між VAL/CTRL і після CTRL; обидва порядки UART/ISR обробки одного wrap;
VAL=0/reload; попередні RX wrap/overflow/ORE/TC та frozen snapshot перевірки.
FreeRTOS POSIX продуктова логіка також PASS. Це не час STM32.

Runner перевірено на восьми штучних наборах PowerShell 7.4.7 Linux. Коректні SAVE
з/без `> ` приймаються; rx_bytes=58 або 590, sav замість save, generation=0,
saves=0 і FATAL відхиляються. Тест відновлює wokwi.toml і створює ZIP при відмові.
Точні результати: docs/metrics/uart-priority-host-20261129/.
Новий кандидат Wokwi ще НЕ перевірено; наступний Smoke потрібен для висновку.

## Запуск

Вміст LR4_UART_Priority_Update.zip розпакувати в E:\vsstudio\sp_labs\lab4
із заміною файлів. Готові HEX/ELF уже є. У цій папці виконати один рядок:

```powershell
powershell -noprofile -executionpolicy bypass -file .\tools\run-lr4.ps1 -case smoke
```

У BOOT очікується build=src-be57aaa07b33. Надіслати новий RESULTS_ZIP.
CompareBaseline починається після чистого Smoke.
