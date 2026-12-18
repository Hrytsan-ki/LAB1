# Архітектура AI-агента

## Призначення

Агент `build-engineer` автоматизує створення та перевірку мінімального кросплатформного проєкту на TypeScript для варіанту 6. Він зменшує кількість повторюваних дій, розділяє генерацію, збірку, тестування та CI на окремі етапи й припиняє роботу при помилці.

## Manifest і структура

Manifest агента розташований у [agents/build-engineer.agent.md](../agents/build-engineer.agent.md). Він визначає роль, межі відповідальності, правила роботи з файлами, заборонені дії та критерії успішного завершення.

| Елемент | Роль | Основні файли |
|---|---|---|
| Agent manifest | Надає агенту роль, правила та визначення готовності | `agents/build-engineer.agent.md` |
| Skill `project-scaffold` | Створює каркас TypeScript-прєкту | `skills/project-scaffold/SKILL.md` |
| Skill `build-and-test` | Налаштовує npm, TypeScript, Vitest і тестову функцію | `skills/build-and-test/SKILL.md` |
| Skill `github-actions` | Створює кросплатформний CI workflow і допоміжні скрипти | `skills/github-actions/SKILL.md` |
| Команди | Запускають окремі операції або перевірку | `prompts/*.prompt.md` |
| Оркестратор `init` | Послідовно запускає етапи лабораторної роботи | `prompts/init.prompt.md` |

Ця реалізація використає каталоги `agents/`, `prompts/` і `skills/`, які підтримуються поточним AI-середовищем. Вона зберігає ту саму функціональність, що й рекомендована структура `.github/agents/`, `.github/prompts/` і `.github/skills/`.

## Skills

### project-scaffold

- Вхід: `language` (`TypeScript` або `ts`), `project_name`, необов'язковий `target_dir`.
- Результат: `src/`, `tests/`, `src/index.ts`, початковий `package.json`, `README.md` і `.gitignore`.
- Перевірка: наявність файлу Hello World, структури каталогів і валідної команди `start`.

### build-and-test

- Вхід: `language`, необов'язковий `project_dir` і `subcommand`.
- Результат: `tsconfig.json`, `vitest.config.ts`, `src/math.ts`, `tests/math.test.ts` і npm-скрипти.
- Перевірка: успішне виконання `npm run build` і тесту `BasicAddition`.

### github-actions

- Вхід: `language`, `branches`, `node_version` і `project_dir`.
- Результат: `.github/workflows/ci.yml`, `ci.sh` і `ci.bat`.
- Перевірка: валідний YAML, тригери для `develop` і `master`, матриця трьох ОС і виклик допоміжних скриптів.

## Команди

| Команда | Передумова | Основний результат |
|---|---|---|
| `git-init` | Поточний workspace | Перевірений або ініціалізований Git-репозиторій |
| `create-project` | Наявність валідної назви проєкту | Початковий каркас TypeScript |
| `create-build` | Наявний каркас і `package.json` | Конфігурація збірки та Vitest-тест |
| `create-actions` | Наявна система збірки | CI workflow і `ci.sh`/`ci.bat` |
| `check` | Створені файли проєкту | Read-only звіт перевірок |
| `init` | Доступні попередні команди | Повний послідовний сценарій і фінальний звіт |

## Потік даних і оркестрація

```text
git-init
  -> перевірка/ініціалізація Git і .gitignore
create-project
  -> package.json, src/, tests/, README.md
create-build
  -> TypeScript/Vitest конфігурація та тест
create-actions
  -> ci.sh, ci.bat, .github/workflows/ci.yml
check
  -> read-only звіт про структуру, build, test і YAML
```

Параметри передаються поетапно: від `language` і назви проєкту до каталогу проєкту, npm-скриптів і CI-конфігурації. Оркестратор `init` виконує етапи строго послідовно.

## Обробка помилок

- Помилковий крок зупиняє наступну операцію.
- Повідомляється точна перевірка або команда, яка не пройдена.
- Не приховується ненульовий exit code, помилка TypeScript або падіння тесту.
- Наступна команда пропонується лише як конкретне виправлення.
- Кожне повторне виконання повинно бути ідемпотентним і не видаляти наявні зміни.

## Межі безпеки

Агент не видаляє файли, не змінює історію Git примусово, не змінює захист гілок і не публікує секрети. Артефакти `node_modules/`, `dist/`, `build/`, `coverage/` і файли `.env` мають залишатися поза Git.
