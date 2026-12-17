---
description: Перевірити агента, структуру, збірку, тести, CI workflow і Git без зміни файлів проєкту
agent: build-engineer
---

# Check

Перевірити готовність проєкту варіанта 6 (TypeScript + npm scripts + Vitest). Команда **не змінює файли проєкту**.

## Правила виконання

- Не створювати, не видаляти й не редагувати файли проєкту.
- Не виконувати `npm install`, `npm ci`, `git init`, `git add`, `git commit`, не змінювати гілки та remotes.
- Дозволено запускати `npm run build` і `npm test`. Вони створюють лише `dist/`, який ігнорується Git і не вважається файлом проєкту.
- Якщо `node_modules/` відсутній, позначити ПОМИЛКА з підказкою «виконайте `npm ci`» і пропустити кроки 5–6.
- Кожну перевірку виконувати окремо й фіксувати статус: OK / ПОПЕРЕДЖЕННЯ / ПОМИЛКА. Не зупинятися на першій помилці, зібрати всі.

## Перевірки

1. **Середовище.** `node -v` (≥ 22), `npm -v`, `git --version`.
2. **Агент.**
   - Існує `.github/agents/build-engineer.agent.md` і містить розділи ролі, scope, заборонених дій, workflow та критеріїв завершення.
   - Існують `.github/skills/project-scaffold/SKILL.md`, `.github/skills/build-and-test/SKILL.md`, `.github/skills/github-actions/SKILL.md`; у кожному є призначення, входи, виходи, перевірки, приклад і сценарій помилки.
   - Існують prompts: `git-init`, `create-project`, `create-build`, `create-actions`, `check`, `init`.
   - У `init` порядок викликів: `git-init`, `create-project`, `create-build`, `create-actions`, `check`.
3. **Структура проєкту.** Існують `src/index.ts`, `src/math.ts`, `tests/math.test.ts`, `tsconfig.json`, `vitest.config.ts`, `package.json`, `package-lock.json`, `scripts/make-launchers.mjs`, `ci.sh`, `ci.bat`, `README.md`, `.gitignore`.
4. **Конфігурація.**
   - `package.json` — валідний JSON зі скриптами `build`, `start`, `test`, `test:run`, `check:yaml`.
   - `devDependencies` містять `typescript`, `vitest`, `js-yaml`.
   - `.gitignore` містить `node_modules/`, `dist/`, `build/`, `coverage/`, `.env`.
5. **Складання.** `npm run build` завершується кодом `0`; існують `dist/index.js`, `dist/hello`, `dist/hello.cmd`; `node dist/index.js` виводить `Hello, World!`.
6. **Тести.** `npm test` завершується кодом `0`, тест `BasicAddition` присутній у виводі та пройдений.
7. **Workflow.**
   - `npm run check:yaml` успішний.
   - Тригери `push` і `pull_request` для `develop` і `master`.
   - Матриця містить `ubuntu-latest`, `windows-latest`, `macos-latest`.
   - Workflow викликає `ci.sh` і `ci.bat` та не містить прямих `npm`, `npx`, `vitest`, `tsc`.
   - Є крок `actions/upload-artifact` для `dist/`.
   - `ci.sh` містить `set -euo pipefail`; у `ci.bat` кожен `npm` має `call` і `|| exit /b 1`.
8. **Git.**
   - `git ls-files dist node_modules build coverage` порожній.
   - У відстежуваних і нових файлах немає секретів: пошук `grep -rEi "(token|password|secret|api[_-]?key)\s*[:=]"` без збігів (збіги в документації пояснити).
   - `git status --short --branch` виконано успішно.

## Підсумковий звіт

Вивести таблицю: `№ | Перевірка | Статус | Деталі`. Нижче вказати кількість OK, ПОПЕРЕДЖЕНЬ і ПОМИЛОК та для кожної ПОМИЛКИ конкретну команду або зміну для виправлення.

**Загальний результат: УСПІХ лише якщо ПОМИЛОК немає.** Не позначати перевірку як успішну, якщо команда повернула ненульовий код або очікуваний файл чи правило відсутні. Не приховувати помилки.