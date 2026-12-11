# ЛР №1 із системного програмування вбудованих систем

Прошивка мовою C для STM32 HAL, форма B. Використано NUCLEO-C031C6 з MPU-6050 на I²C1, потенціометром на ADC1 і кнопкою на GPIO. Монітор USART2 відображає статус запуску, ознаку WHO_AM_I, секундні tick, покази ADC та стан кнопки.

## Запуск у Windows через VS Code

1. Розпакуй архів у звичайну теку та відкрий її через **File → Open Folder** у VS Code. У корені мають бути diagram.json і wokwi.toml.
2. Встанови [Wokwi Simulator](https://marketplace.visualstudio.com/items?itemName=wokwi.wokwi-vscode) і активуй розширення, якщо воно запропонує це зробити. Архів з готовою збіркою містить build/firmware.hex і build/firmware.elf.
3. Натисни **F1 → Wokwi: Start Simulator**. Відкрий Serial Monitor, якщо його не видно автоматично.
4. Дочекайся трьох tick, зміни положення потенціометра і натисни кнопку. Стан кнопки з'являється окремим рядком, а показ ADC оновлюється раз на секунду.
5. Для логічного аналізатора зупини симуляцію після стартового обміну I²C, відкрий запис VCD у переглядачі та перевір D0 = SCL, D1 = SDA. D2 відповідає UART TX.

## Збирання

Для локальної збірки потрібні GNU Make і arm-none-eabi-gcc з newlib. Збірку можна повторити у WSL або Linux.

    make build-local

Для відтворення збірки в Docker використовуй Docker Desktop з інтеграцією WSL або Docker на Linux.

    make toolchain
    make build

Команди **make flash** і **make monitor** запускають ту саму сесію Wokwi CLI з монітором. CLI потребує налаштованої авторизації. У VS Code цю дію виконує **Wokwi: Start Simulator**. Перезапуск симуляції завантажує актуальну прошивку.

## Звіт і наступна робота

- **firmware/stm32-lr1.ioc** — Pinout і Clock Configuration у STM32CubeMX. Для генерації коду в CubeMX використовуй окрему копію проєкту. Збірка в архіві використовує наданий HAL і готові функції MX_*_Init().
- **docs/hardware-components.md** — підключення й посилання на специфікації.
- **docs/PRD.md** — продуктова ідея, вісім вимог і план тестування.
- **docs/video.md** — сценарій запису на 2–3 хвилини.

Для здачі методичка вимагає приватний репозиторій і pull request до гілки main. Додай до репозиторію вихідні файли, PDF-звіт і скриншоти. Звіт має містити посилання на відповідні Git-коміти, PR і відео на Google Drive. Ігнорований каталог build/ можна відтворити командою збірки.

### Git перед здачею

Якщо репозиторій створюєш з нуля, створи на GitHub або GitLab порожній **приватний** репозиторій. У Git Bash виконай у теці проєкту ці команди, підставивши URL свого репозиторію.

    git init -b main
    git commit --allow-empty -m "Initialize repository"
    git remote add origin YOUR_PRIVATE_REPOSITORY_URL
    git push -u origin main
    git switch -c lab-1

Зроби коміти за кроками роботи. Для першого додай код, схему і збірку, для другого — PRD, опис компонентів і звіт із матеріалами демонстрації.

    git add firmware docker Makefile wokwi.toml diagram.json .gitignore LICENSE README.md
    git commit -m "Add STM32 HAL firmware and Wokwi configuration"
    git add docs
    git commit -m "Document Lab 1 and product requirements"
    git push -u origin lab-1

Відкрий PR з lab-1 у main і додай викладача на рев’ю. Посилання на коміт із кодом, PR і відео впиши у Word, експортуй свіжий PDF у docs та онови гілку PR. Для п'яти труднощів у розділі 3.5 зазнач посилання на коміти, що містять відповідні файли. Перед здачею перевір доступ викладача до репозиторію та відео.
