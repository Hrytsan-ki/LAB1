---
description: Створити CI-скрипти ci.sh/ci.bat і workflow GitHub Actions для Windows, Linux і macOS через skill github-actions
agent: build-engineer
---

# Create actions

Створити CI-конфігурацію варіанта 6 (TypeScript + npm scripts + Vitest) командою `create-actions`.

## Передумови

- Виконано `create-build`: існують `package.json`, `package-lock.json`, `tests/math.test.ts`, `scripts/make-launchers.mjs`.

## Аргументи

- `branches` — необов'язковий; за замовчуванням `["develop", "master"]`.
- `node_version` — необов'язковий; за замовчуванням `"22"`.
- `project_dir` — необов'язковий; за замовчуванням `.`.

## Порядок дій

1. Перевірити передумови. Якщо їх немає, зупинитися й порадити виконати `create-build`.
2. Прочитати `.github/skills/github-actions/SKILL.md` і виконати його з параметрами:
   - `language`: `TypeScript`
   - `branches`, `node_version`, `project_dir`: із аргументів
3. Виконати skill. Не відтворювати його файли самостійно.
4. Skill має створити:
   - `ci.sh`: `set -euo pipefail`, потім `node -v`, `npm -v`, `npm ci`, `npm run build`, `npm test`, `./dist/hello`;
   - `ci.bat`: перед кожним `npm` стоїть `call`, після кожної команди `|| exit /b 1`, останній крок `call dist\hello.cmd`;
   - `.github/workflows/ci.yml`: одна job `build`, `strategy.matrix.os` = `ubuntu-latest`, `windows-latest`, `macos-latest`, `fail-fast: false`; тригери `push` і `pull_request` для `develop` і `master`; кроки `actions/checkout`, `actions/setup-node` (Node `22`), `bash ci.sh` (`if: runner.os != 'Windows'`), `ci.bat` (`if: runner.os == 'Windows'`, `shell: cmd`), `actions/upload-artifact` із `dist/` (ім'я містить `matrix.os`) та підсумок у `$GITHUB_STEP_SUMMARY`.
   - Скрипт на Unix викликається як `bash ci.sh`, бо агент не виконує `git add` і не може виставити біт виконання.
5. Виконати перевірки та повідомити результат кожної (OK / ПОМИЛКА):
   - існують `.github/workflows/ci.yml`, `ci.sh`, `ci.bat`;
   - YAML валідний: `npm run check:yaml`;
   - тригери `push` і `pull_request` задано для `develop` і `master`;
   - у матриці рівно три ОС;
   - у `ci.yml` немає прямих викликів `npm`, `npx`, `vitest`, `tsc`;
   - у `ci.bat` кожен `npm` має `call` і `|| exit /b 1`;
   - у файлах немає секретів.

## Повторний запуск

Не дублювати кроки в workflow. Не перезаписувати ручні зміни без явного запиту.

## Обробка помилок

Назвати порушену вимогу й запропонувати конкретне виправлення. Не повідомляти про успіх.

## Обмеження

- Не видаляти файли чи каталоги.
- Не записувати паролі, токени, ключі.
- Не виконувати `git add`, `git commit`, `git push`.