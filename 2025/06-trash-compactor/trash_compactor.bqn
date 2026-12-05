#!/usr/bin/env bqn
RemoveLeadingTrailingAndDuplicates‿Replace ← •Import "../base_structures/string.bqn"
⟨ToMatrix⟩ ← •Import "../base_structures/2d.bqn"
⟨PartitionEnclose⟩ ← •Import "../base_structures/apl.bqn"
⟨RangeUntil⟩ ← •Import "../base_structures/util.bqn"


input ← •FLines"input"

last_line ← ⊑¯1↑input
top ← ¯1↓input

operands ← {•BQN '‿' Replace ' '‿(' ' RemoveLeadingTrailingAndDuplicates 𝕩)}¨top
operands ↩ ToMatrix operands
operators ← last_line/˜' '≠last_line

multiply_cols ← /'*'=operators
sum_cols ← /'+'=operators

# Part 1
•Show (+´{×´𝕩⊏˘operands}¨multiply_cols) + +´{+´𝕩⊏˘operands}¨sum_cols

# Part 2
nums_per_columns ← ∾≢¨last_line PartitionEnclose ˜' '=last_line
nums_per_columns ↩ nums_per_columns + ((¯1+≠nums_per_columns)⥊0)∾1

column_nums ← {𝕩⊏˘ToMatrix top}¨↕≠⊑top
column_nums ↩ •BQN¨column_nums/˜{∨´𝕩≠' '}¨column_nums

GetFrom ← {
  cols ← 𝕩
  npercols ← 𝕩⊏nums_per_columns
  {column_nums⊏˜(𝕩⊑npercols) RangeUntil +´(↕𝕩⊑cols)⊏nums_per_columns}¨↕≠npercols
}

•Show (+´ ×´¨GetFrom multiply_cols) + +´+´¨GetFrom sum_cols
