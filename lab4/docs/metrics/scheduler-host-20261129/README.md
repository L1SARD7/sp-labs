# Межі локальних перевірок

result.json і відповідні .log: HOST_LOGIC_NOT_MCU, справжній POSIX FreeRTOS і моделі clock/UART. runner-result.json та capture-result.json: mock CLI/GDB, перевірка PowerShell-інструментів; це не MCU, часові числа fixtures не є вимірами STM32. identity-checks.json: source IDs, SHA256 і незмінність архівних джерел. MCU-only PRIMASK assert та нові runtime-стеки/таймінги потребують фактичного Wokwi. Жоден mock PASS не вважається PASS S2.
