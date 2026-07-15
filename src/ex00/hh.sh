#!/bin/sh
[ -z "$1" ] && { echo "Usage: $0 <vacancy_name>" >&2; exit 1; }
curl -sf -A "hh-parser" "https://api.hh.ru/vacancies?text=$(printf '%s' "$1" | jq -sRr @uri)&per_page=20" | jq '.' > hh.json || {
    echo "Error: Failed to fetch or process data" >&2
    rm -f hh.json 2>/dev/null
    exit 1
}