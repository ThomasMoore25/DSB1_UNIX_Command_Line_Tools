#!/bin/sh
# Интерпретатор: POSIX-совместимая оболочка (/bin/sh)
# Обязательно по ТЗ: «Use the interpreter /bin/sh»

# ──────────────── 1. Заголовок ────────────────
# head -n 1 — извлекает первую строку (заголовок CSV)
# > — перезаписывает файл с нуля
head -n 1 ../ex02/hh_sorted.csv > hh_positions.csv

# ──────────────── 2. Цикл по строкам тела CSV ────────────────
# tail -n +2 — все строки, начиная со 2-й (пропускаем заголовок)
# while IFS= read -r line — безопасное чтение каждой строки:
#   IFS= — отключает разделение по пробелам/табам (чтобы не исказилась строка)
#   -r — отключает обработку обратных слэшей (\n, \t остаются как есть)
tail -n +2 ../ex02/hh_sorted.csv | while IFS= read -r line; do

  # ──────────────── 3. Извлечение поля "name" ────────────────
  # CSV имеет формат: "id","created_at","name","has_test","url"
  # При разбиении по кавычке (") поля нумеруются так:
  #   1: (пусто), 2: id, 3: ",", 4: created_at, 5: ",", 6: name ← НУЖНОЕ
  # cut -d'"' -f6 — вырезать 6-е поле при разделителе " (кавычка)
  name=$(echo "$line" | cut -d'"' -f6)

  # ──────────────── 4. Подготовка к поиску ────────────────
  # По умолчанию результат = "-"
  result="-"
  # Приводим к нижнему регистру для регистронезависимого поиска
  # tr '[:upper:]' '[:lower:]' — POSIX-совместимая замена заглавных на строчные
  lower_name=$(echo "$name" | tr '[:upper:]' '[:lower:]')

  # ──────────────── 5. Проверка наличия ключевых слов ────────────────
  # grep -c "word" — подсчитывает, сколько раз "word" встречается в строке
  # Так как строка одна — 0 = не найдено, ≥1 = найдено
  has_junior=$(echo "$lower_name" | grep -c "junior")
  has_middle=$(echo "$lower_name" | grep -c "middle")
  has_senior=$(echo "$lower_name" | grep -c "senior")

  # Если хотя бы одно слово найдено — формируем result
  if [ "$has_junior" -gt 0 ] || [ "$has_middle" -gt 0 ] || [ "$has_senior" -gt 0 ]; then
    result=""
    # Порядок: Junior → Middle → Senior (как в ТЗ: "Middle/Senior")
    if [ "$has_junior" -gt 0 ]; then
      result="Junior"
    fi
    if [ "$has_middle" -gt 0 ]; then
      if [ -n "$result" ]; then  # -n — строка не пустая
        result="$result/Middle"
      else
        result="Middle"
      fi
    fi
    if [ "$has_senior" -gt 0 ]; then
      if [ -n "$result" ]; then
        result="$result/Senior"
      else
        result="Senior"
      fi
    fi
  fi

  # ──────────────── 6. Замена поля с помощью sed ────────────────
  # sed "s#old#new#" — заменить первое вхождение 'old' на 'new'
  # Почему '#' вместо '/'? Потому что в name могут быть слэши:
  #   Например: "Junior ML Engineer / Data Scientist"
  #   С '/' было бы: s/"Junior ML Engineer / Data Scientist"/"Junior"/ → ошибка (3 слэша!)
  #   С '#' — безопасно: s#"Junior ML Engineer / Data Scientist"#"Junior"#
  echo "$line" | sed "s#\"$name\"#\"$result\"#"

# ──────────────── 7. Дописать результат в файл ────────────────
# >> — дописать в конец файла (заголовок уже есть)
done >> hh_positions.csv