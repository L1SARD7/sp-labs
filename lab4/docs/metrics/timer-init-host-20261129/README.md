# Межі локальних перевірок

HOST_LOGIC_NOT_MCU: реальний POSIX FreeRTOS, датчики, snapshot, RX/TC, COUNTFLAG, timer init, PI/queue/starvation. Новий register-model тест бере точне тіло production vPortSetupTimerInterrupt, перевіряє збереження сирих байтів пріоритету і VAL та правильні LOAD/CTRL; точна стара функція не проходить цей контракт. Це не вимір фактичної поведінки NVIC у Wokwi.

capture-result.json і auto-capture-result.json — HOST_MOCK: FATAL/відсутність FATAL, OK/empty detach, сумісність S2, автоматичний знімок тільки при Smoke FATAL, відсутність retry при API Error, збереження первинного FAIL навіть після отриманого знімка або помилки збирача, конфігурація й вкладений result ZIP. MCU runtime нового build ще очікується.
