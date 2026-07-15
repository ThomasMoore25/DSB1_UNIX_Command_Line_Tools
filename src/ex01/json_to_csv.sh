#!/bin/sh

# jq -r -f filter.jq ../ex00/hh.json > hh.csv
#
# Флаги jq:
#   -r (raw-output) — выводить строки сырыми
#        без -r:  "\"id\",\"created_at\"..."
#        с -r:    "id","created_at",...
#   -f filter.jq   — прочитать фильтр из файла (вместо ввода в командной строке)
#
# ../ex00/hh.json — путь к JSON из упражнения 00
# > hh.csv        — перезаписать вывод в CSV-файл
jq -r -f filter.jq ../ex00/hh.json > hh.csv
