---
description: Налаштувати складання (tsc), тестову функцію та Vitest-тест BasicAddition через skill build-and-test
agent: build-engineer
---

# Create build

Налаштувати складання й тестування проєкту варіанта 6 (TypeScript + npm scripts + Vitest) командою `create-build`.

## Передумови

- Виконано `create-project`: існують `package.json` і `src/index.ts`.
- Встановлено Node.js ≥ 22 і npm (`node -v`, `npm -v`).

## Аргументи

- `project_dir` — необов'язковий; за замовчуванням `.`.
- `subcommand` — необов'язковий; за замовчуванням `all`. Допустимі: `all`, `configure-build`, `create-function`, `create-tests`. Інше значення: зупинитися з помилкою.

## Порядок дій

1. Перевірити передумови. Якщо `package.json` немає, зупинитися й порадити спочатку виконати `create-project`.
2. Прочитати `.github/skills/build-and-test/SKILL.md` і виконати його з параметрами:
   - `language`: `TypeScript`
   - `project_dir`, `subcommand`: із аргументів
3. Виконати skill. Не відтворювати його файли чи конфігурацію самостійно.
4. Для `all` і `configure-build` skill має забезпечити:
   - `tsconfig.json` (`rootDir: src`, `outDir: dist`, `strict: true`);
   - `vitest.config.ts` (тести з `tests/**/*.test.ts`);
   - у `package.json` скрипти `build`, `start`, `test`, `test:run`, `check:yaml`;
   - `devDependencies`: `typescript`, `vitest`, `@types/node`, `js-yaml`;
   - `scripts/make-launchers.mjs`, який після `tsc` створює `dist/hello` (shell-запускач) і `dist/hello.cmd` (Windows-запускач); `npm run build` викликає його автоматично;
   - виконаний `npm install`, тобто створено й залишено в репозиторії `package-lock.json`.
5. Для `all` і `create-function`: `src/math.ts` з `add(a: number, b: number): number`.
6. Для `all` і `create-tests`: `tests/math.test.ts` з тестом `BasicAddition` (`add(2, 3) === 5`).
7. Виконати перевірки та повідомити результат кожної (OK / ПОМИЛКА):
   - існують `tsconfig.json`, `vitest.config.ts`, `src/math.ts`, `tests/math.test.ts`, `scripts/make-launchers.mjs`, `package-lock.json`;
   - у `package.json` є скрипти `build`, `start`, `test`, `test:run`, `check:yaml`;
   - `npm run build` завершується кодом `0`;
   - після збірки існують `dist/index.js`, `dist/hello`, `dist/hello.cmd`;
   - `node dist/index.js` виводить `Hello, World!`;
   - `npm test` завершується кодом `0`, тест `BasicAddition` виконано й пройдено.

## Повторний запуск

Не дублювати ключі в `package.json` і `tsconfig.json`, не перезаписувати ручні зміни. Якщо `package-lock.json` уже існує, оновлювати його лише за потреби.

## Обробка помилок

Назвати підкоманду, крок і точну причину збою та запропонувати конкретне виправлення. Не продовжувати й не повідомляти про успіх.

## Обмеження

- Не видаляти файли чи каталоги.
- Не додавати до Git `dist/`, `build/`, `node_modules/`, `coverage/` і секрети.
- Не виконувати `git add` і `git commit`.