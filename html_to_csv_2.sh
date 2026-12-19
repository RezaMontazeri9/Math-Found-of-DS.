#!/usr/bin/env bash
set -euo pipefail

INPUT="SOCR Data KneePainData 041409 - SOCR.html"
OUTPUT="SOCR_Data_KneePainData_041409.csv"

if [[ ! -f "$INPUT" ]]; then
  echo "Error: input file not found: $INPUT" >&2
  exit 1
fi

echo "Input: $INPUT"
echo "Total lines: $(wc -l < "$INPUT")"
echo "Total <table> tags: $(grep -o '<table' "$INPUT" | wc -l)"
echo "Total wikitable: $(grep -o 'wikitable' "$INPUT" | wc -l)"

# 1) پیدا کردن خط هدر x
X_LINE=$(grep -n -i -E '<th[^>]*>[[:space:]]*x[[:space:]]*</th>' "$INPUT" | head -1 | cut -d: -f1)

if [[ -z "$X_LINE" ]]; then
  echo "Error: could not find <th>x</th> header" >&2
  echo "Fallback search:" >&2
  grep -n -i -E '<th[^>]*>[[:space:]]*x' "$INPUT" | head -5 >&2 || true
  exit 1
fi

echo "Found x header at line: $X_LINE"

# 2) پیدا کردن شروع جدول wikitable قبل از هدر
TABLE_START=$(awk -v xline="$X_LINE" '
  /<table[^>]*wikitable/ { last = NR }
  NR == xline { print last; exit }
' "$INPUT")

if [[ -z "$TABLE_START" ]]; then
  echo "Error: no wikitable found before line $X_LINE" >&2
  exit 1
fi

# 3) پیدا کردن پایان جدول بعد از هدر
TABLE_END=$(awk -v xline="$X_LINE" '
  NR >= xline && /<\/table>/ { print NR; exit }
' "$INPUT")

if [[ -z "$TABLE_END" ]]; then
  echo "Error: no </table> found after line $X_LINE" >&2
  exit 1
fi

echo "Extracting table: lines $TABLE_START .. $TABLE_END"

# 4) استخراج و تبدیل به CSV
sed -n "${TABLE_START},${TABLE_END}p" "$INPUT" | awk '
BEGIN {
  print "x,Y,View"
  in_row = 0; in_td = 0; td = ""; n = 0
  vals[1] = vals[2] = vals[3] = ""
}

function flush_row() {
  if (n == 3) {
    for (i = 1; i <= 3; i++) {
      gsub(/^[[:space:]]+/, "", vals[i])
      gsub(/[[:space:]]+$/, "", vals[i])
      gsub(/\r/, "", vals[i])
    }
    print vals[1] "," vals[2] "," vals[3]
  }
  n = 0; vals[1] = vals[2] = vals[3] = ""; td = ""; in_td = 0; in_row = 0
}

{
  line = $0

  if (line ~ /<tr[[:space:]>]/) {
    in_row = 1; n = 0; td = ""; in_td = 0
    next
  }

  if (!in_row) next

  if (in_td && line ~ /<\/td>/) {
    content = line
    sub(/<\/td>.*$/, "", content)
    td = td content
    n++; vals[n] = td
    td = ""; in_td = 0
    sub(/^.*<\/td>/, "", line)
  }

  while (line ~ /<td[^>]*>/) {
    sub(/^.*<td[^>]*>/, "", line)
    in_td = 1
    if (line ~ /<\/td>/) {
      content = line
      sub(/<\/td>.*$/, "", content)
      td = td content
      n++; vals[n] = td
      td = ""; in_td = 0
      sub(/^.*<\/td>/, "", line)
    } else {
      td = td line
      line = ""
    }
  }

  if (in_td && line != "") td = td line

  if (line ~ /<\/tr>/) flush_row()
}
' > "$OUTPUT"

echo "CSV created: $OUTPUT"
echo "Data rows: $(($(wc -l < "$OUTPUT") - 1))"
head -5 "$OUTPUT"
