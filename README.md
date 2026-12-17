# Лабораторна робота №1

## Титульні дані

- ПІП: **Грицан Мар'ян Степанович**
- Група: **КІ-403**
- Варіант: **6**
- Мова: **TypeScript**
- Система складання: **npm scripts**
- Фреймворк тестування: **Vitest**

## Тема

Проєктування AI-агента для автоматизації розробки та CI/CD.

## Мета

Створити спеціалізованого AI-агента з manifest, skills, commands та orchestrator для генерації, складання, тестування і перевірки кросплатформного проєкту Hello World.

## Опис проєкту

У репозиторії реалізовано агента Build Engineer для автоматизації підготовки мінімального TypeScript-застосунку. Агент розділяє роботу на три повторно використовувані skills:

- `project-scaffold` — створює структуру проєкту й початкові файли;
- `build-and-test` — налаштовує TypeScript, npm scripts і Vitest;
- `github-actions` — створює CI workflow для Windows, Linux і macOS.

Окремі команди виконують ініціалізацію Git, генерацію проєкту, налаштування збірки, налаштування CI та перевірку. Оркестратор `init` запускає весь процес у визначеному порядку й зупиняється при помилці.

## Структура агентських файлів

```text
agents/
  build-engineer.agent.md

prompts/
  git-init.prompt.md
  create-project.prompt.md
  create-build.prompt.md
  create-actions.prompt.md
  check.prompt.md
  init.prompt.md

skills/
  project-scaffold/SKILL.md
  build-and-test/SKILL.md
  github-actions/SKILL.md

docs/
  architecture.md
  usage.md
  ai-journal.md
```

Поточна реалізація розміщує agent manifest, prompts і skills у каталогах `agents/`, `prompts/` і `skills/`, які використовуються доступним AI-середовищем. Відповідність цієї структури рекомендованому формату описано в [docs/architecture.md](docs/architecture.md).

## Manifest і skills

- [Agent manifest](agents/build-engineer.agent.md)
- [Project scaffold skill](skills/project-scaffold/SKILL.md)
- [Build and test skill](skills/build-and-test/SKILL.md)
- [GitHub Actions skill](skills/github-actions/SKILL.md)

## Команди агента

| Команда | Призначення |
|---|---|
| `/git-init` | Перевіряє або створює Git-репозиторій і готує `.gitignore` |
| `/create-project` | Викликає skill `project-scaffold` |
| `/create-build` | Викликає skill `build-and-test` |
| `/create-actions` | Викликає skill `github-actions` |
| `/check` | Перевіряє структуру, збірку, тести та CI без змін |
| `/init` | Послідовно запускає всі етапи від Git до фінальної перевірки |

## Запуск агента

1. Відкрити корінь репозиторію у VS Code.
2. Відкрити AI Chat і завантажити або вибрати manifest `agents/build-engineer.agent.md`.
3. Запустити повний сценарій:

```text
/init
```

Для окремих операцій доступні `/git-init`, `/create-project`, `/create-build`, `/create-actions` і `/check`.

Детальні інструкції наведено в [docs/usage.md](docs/usage.md).

## Локальна перевірка проєкту

Після генерації та налаштування TypeScript-проєкту:

```powershell
npm install
npm run build
npm start
npm run test:run
```

Альтернативний запуск тестів:

```powershell
npx vitest run
```

Очікуваний результат:

- збірка завершується з кодом виходу `0`;
- тест `BasicAddition` проходить успішно;
- команди створюють результат у каталозі збірки;
- `node_modules/`, `dist/`, `build/`, `coverage/` та файли `.env` не відстежуються Git.

## GitHub Actions

Workflow має запускатися для `push` і `pull_request` до гілок `develop` і `master`. Матриця має містити:

- `ubuntu-latest`;
- `windows-latest`;
- `macos-latest`.

Workflow викликає допоміжні скрипти `ci.sh` або `ci.bat`, які виконують встановлення залежностей, збірку й Vitest-тести.

## Документація

- [Архітектура AI-агента](docs/architecture.md)
- [Інструкція запуску](docs/usage.md)
- [Журнал взаємодії з AI](docs/ai-journal.md)

## Правила роботи

- Повторний запуск має бути ідемпотентним.
- Наявні змістовні файли не перезаписуються без явного запиту.
- При помилці наступні етапи не запускаються.
- Секрети, токени, ключі та результати локальної збірки не додаються до репозиторію.
- Agent manifest, skills, prompts, вихідний код, tests і workflow мають бути перевірені перед комітом.
