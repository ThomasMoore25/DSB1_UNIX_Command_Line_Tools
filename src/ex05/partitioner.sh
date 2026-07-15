#!/bin/sh

# Удаляем старые партиции (если есть)
rm -f *.csv

# 1. Заголовок — понадобится для каждого файла
header=$(head -n 1 ../ex03/hh_positions.csv)

# 2. Обрабатываем тело
tail -n +2 ../ex03/hh_positions.csv | while IFS= read -r line; do
  # Извлекаем created_at — 2-е поле по кавычкам (как в ex03)
  created_at=$(echo "$line" | cut -d'"' -f4)
  
  # Извлекаем дату: 2025-11-21T... → 2025-11-21
  date_part=$(echo "$created_at" | cut -d'T' -f1)
  
  # Если файла ещё нет — создаём с заголовком
  if [ ! -f "$date_part.csv" ]; then
    echo "$header" > "$date_part.csv"
  fi
  
  # Дописываем строку
  echo "$line" >> "$date_part.csv"
done