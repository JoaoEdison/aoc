#!/usr/local/bin/apl -s

)COPY ../base_structures/util.apl


input ← ⎕FIO[49] 'input'

last_line ← ↑¯1↑input
top ← ¯1↓input

operands ← ⊃⍎¨top
operators ← last_line/⍨' '≠last_line

multiply_cols ← ⍸'*'=operators
sum_cols ← ⍸'+'=operators

⍝ Part 1
(+/ ×/[1]operands[;multiply_cols]) + +/ +/[1]operands[;sum_cols]

⍝ Part 2
nums_per_columns ← ≢¨last_line⊂⍨' '=last_line
nums_per_columns[≢nums_per_columns] ← nums_per_columns[≢nums_per_columns] + 1

column_nums ← ,/[1]⊃top
column_nums ← ⍎¨column_nums/⍨{∨/⍵≠' '}¨column_nums

∇S← GetFrom cols;npercols
  npercols ← nums_per_columns[cols]
  S ← {column_nums[npercols[⍵] RangeUntil 1++/nums_per_columns[⍳¯1+cols[⍵]]]}¨⍳≢npercols
∇

(+/ ×/¨GetFrom multiply_cols) + +/+/¨GetFrom sum_cols

)OFF
