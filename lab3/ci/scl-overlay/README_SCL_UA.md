# LR3: короткий автоматичний вимір SCL timeout

Мета: після нормального старту притиснути SCL до GND на кілька секунд,
отримати MPU_FAULT value=2 / mpu=TIMEOUT, звільнити SCL і підтвердити
MPU_RECOVERED / mpu=OK. Прошивка та WASM чипів лишаються наявними.

Файл lr3-rev5-metrics(3).vcd з останнього завантаження містить лише
початкові рівні при t=0 (447 B); вимірювання тесту в ньому немає.

## Застосування

1. Покласти LR3_SCL_Test.zip у папку проєкту lab3_7_final.
2. Розпакувати вміст у поточну папку через PowerShell:

    Expand-Archive -LiteralPath .\LR3_SCL_Test.zip -DestinationPath . -Force

3. У тому самому PowerShell, де налаштовано WOKWI_CLI_TOKEN, виконати:

    .\wokwi-cli-win-x64.exe . --diagram-file diagram-scl-timeout.json --scenario scl-timeout.yaml --timeout 15000 --serial-log-file lr3_tests/results/scl-timeout.log --vcd-file lr3_tests/results/scl-timeout.vcd

4. Дочекатися Scenario completed successfully та VCD file written.
5. Надіслати scl-timeout.log і scl-timeout.vcd з lr3_tests/results.

Якщо термінал було закрито і CLI просить токен, задати його заново
командою нижче без змін, а сам CI token вставити лише на прихований запит:

    $env:WOKWI_CLI_TOKEN = ([System.Net.NetworkCredential]::new("", (Read-Host "Встав CI token" -AsSecureString))).Password.Trim()

Тест автоматичний: кнопки й перемикачі вручну не потрібні.
Очікувана тривалість близько 7 секунд часу симуляції; реальний час залежить
від швидкості симулятора. --timeout 15000 означає 15 секунд часу симуляції.
При помилці зберегти її текст; це не успішне вимірювання.

## Канали та межі виміру

- D0 тепер SCL: записується сама електрична лінія шини.
- D2 IMU_TASK: блок I2C, а не вся задача з перетворенням та UART.
- D1 REACT залишається окремим PA9 probe і не є реакцією MPU_RECOVERED.
- Окрема кнопка scl_clamp без bounce з'єднує SCL із GND через set-control.
- Звичайний перемикач fault лишається справа; SDA не притискається.
- Відрізок SCL=0 потрібно виділити за довгим LOW на D0; min/avg/max
  IMU_TASK оцінюються окремо для нормального, стабільного аварійного
  та відновленого станів. Межові імпульси та передавання REPORT слід
  відокремити. Умову HAL tick delta>=2ms не підмінюють точним виміром 2,000ms.

Сценарій виконано 20.11.2026. Повні scl-timeout.log/.vcd збережено в raw;
результати, CSV та розкодування UART — у analysis/scl_analysis. Вимір:
111 невдалих I2C-блоків, max3741,750 мкс; recovery до UART34464,950 мкс.
