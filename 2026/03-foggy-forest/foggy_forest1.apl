#!/usr/local/bin/apl -s


⍝ For each tree, if the next down square is inside the area and is in set of
⍝ trees counts 1.

input ← ⎕FIO[49] 'input'
limit ← ≢input
trees ← ⍸'#'=⊃input

∇Z← CountSquares tree
  sum ← 0
  l ← 1
  BEGIN:
    →((limit<tree[1]+l)∨(limit<tree[2]+l))⍴END
      square ← tree ((1⌷tree) (2⌷tree+l)) ((1⌷tree+l) (2⌷tree)) ((1⌷tree+l) (2⌷tree+l))
      →(4>≢square ∩ trees)⍴NEXT
        sum ← sum + 1
      NEXT:
        l ← l + 1
        →BEGIN
    END:
      Z ← sum
∇

+/CountSquares¨trees

)OFF
