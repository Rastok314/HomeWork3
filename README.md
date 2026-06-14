# Docker Data Pipeline

## Структура

- generator — генерирует CSV-файл
- analysator — строит HTML-отчёт по CSV
- data — общая директория для результатов

## Начало работы
```bash
cd <project_directory>
chmod +x run.sh
```

## Сборка
```bash
./run.sh build_generator
./run.sh build_reporter
```

## Генерация данных

```bash
./run.sh run_generator
```

## Построение отчёта

```bash
./run.sh run_reporter
```

## Просмотр содержимого data

```bash
./run.sh inside_generator
./run.sh inside_reporter
```

## Очистка результатов

```bash
./run.sh clear_data
```

## Структура проекта

```bash
./run.sh structure
```
