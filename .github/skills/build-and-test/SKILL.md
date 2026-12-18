---
name: build-and-test
description: >
  Створює та налаштовує систему складання через npm scripts, тестову функцію
  та юніт-тести на Vitest для проєкту TypeScript (6 варіант), а також перевіряє
  успішність збірки та проходження тестів.
---

# Skill: build-and-test (Варіант 6 — TypeScript + npm scripts + Vitest)

## Призначення
Цей skill описує створення конфігурації складання TypeScript, скриптів у `package.json`, тестової функції та юніт-тесту на **Vitest** після етапу `project-scaffold`. Використовується командою `create-build`.

Для зручності логічно поділяється на три підкоманди / етапи:
* `configure-build` — налаштування `tsconfig.json`, `vitest.config.ts` та `npm`-скриптів (`build`, `test`, `test:run`, `start`) у `package.json`.
* `create-function` — створення тестової функції (зокрема `add(a: number, b: number): number` для базової арифметичної перевірки) у `src/math.ts` та узгодження з `src/index.ts`.
* `create-tests` — створення юніт-тесту у `tests/math.test.ts` із тестовим кейсом `BasicAddition` на базі Vitest.

## Вхідні дані (параметри)
* **language** (обов'язковий): для 6 варіанту має бути `TypeScript` (або `ts`).
* **project_dir** (необов'язковий, за замовчуванням `.`): кореневий каталог проєкту, де вже виконано `project-scaffold`.
* **subcommand** (необов'язковий, за замовчуванням `all`): можна запустити окрему підкоманду (`configure-build`, `create-function`, `create-tests`) або повний набір (`all`).

## Вихідні файли та результати
Skill створює або ідемпотентно оновлює такі файли (не перезаписуючи ручні зміни користувача без узгодження та не дублюючи конфігурації):
1. **Конфігурація складання та тестів**:
   * `tsconfig.json` — налаштування компіляції TypeScript (наприклад, `rootDir: "src"`, `outDir: "dist"`, `target`, `module`, `strict: true`).
   * `vitest.config.ts` — конфігурація Vitest для пошуку тестів у `tests/**/*.test.ts`.
   * `package.json` — оновлений блок `"scripts"` (`"build"`, `"test"`, `"test:run"`, `"start"`) та залежності/devDependencies для TypeScript і Vitest (`typescript`, `vitest`).
2. **Тестова функція**:
   * `src/math.ts` — експортована функція `add(a: number, b: number): number` (повертає `a + b`), доступна для імпорту в тестах та коді застосунку.
3. **Юніт-тест**:
   * `tests/math.test.ts` — тест на Vitest (`describe` / `it` / `test` / `expect`), що містить тест `BasicAddition` (перевіряє додавання чисел, зокрема `add(2, 3) === 5` та від'ємні/дробові числа).

## Правила та обмеження виконання
* Не видаляти існуючі файли чи каталоги.
* При повторному запуску не дублювати ключі в `package.json` чи `tsconfig.json` і не руйнувати існуючі файли проєкту.
* Не додавати артефакти складання (`dist/`, `build/`, `node_modules/`, `coverage/`) та секрети до Git.

## Обов'язкові перевірки після виконання
Після генерації skill зобов'язаний виконати та зафіксувати перевірки:
1. **Наявність конфігурації та скриптів**: перевірити існування `tsconfig.json`, `vitest.config.ts`, `src/math.ts`, `tests/math.test.ts` і наявність у `package.json` скриптів збірки та запуску тестів.
2. **Перевірка складання**: виконати команду складання (наприклад, `npm run build`) і переконатися, що вона завершується кодом виходу `0` без помилок компіляції TypeScript.
3. **Перевірка юніт-тестів**: виконати запуск тестів через Vitest (наприклад, `npx vitest run` або `npm test`) і переконатися, що тест `BasicAddition` проходить успішно.

## Приклад входу
* `language`: `"TypeScript"`
* `project_dir`: `"."`
* `subcommand`: `"all"`

## Очікуваний результат
* Створено `tsconfig.json`, `vitest.config.ts`, `src/math.ts` та `tests/math.test.ts`.
* У `package.json` налаштовано `npm`-скрипти для складання та запуску Vitest.
* Команда складання виконується без помилок, а юніт-тест `BasicAddition` пройдений успішно.

## Типовий сценарій помилки та дії у відповідь
* **Сценарій помилки**: відсутній `package.json` (не виконано `project-scaffold`), або в `src/math.ts` / `tests/math.test.ts` є синтаксична чи типізаційна помилка TypeScript, або тест `BasicAddition` падає через некоректну реалізацію `add`.
* **Поведінка skill при помилці**:
  1. Негайно зупинити подальше виконання skill та не вважати крок успішним.
  2. Вивести чітке повідомлення про помилку із зазначенням підкоманди та причини збою (наприклад: `ERROR [build-and-test:create-tests]: Test 'BasicAddition' failed in tests/math.test.ts`).
  3. Запропонувати конкретне виправлення (виконати `create-project` спочатку, виправити помилку типізації в `src/math.ts` або оновити конфігурацію) і передати статус помилки команді `create-build` / оркестратору `init`.