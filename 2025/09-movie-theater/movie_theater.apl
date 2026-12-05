#!/usr/local/bin/apl -s

)COPY ../base_structures/util.apl


]BOXING 8

input ← ⎕FIO[49] 'input'
input ← {⍎¨',' Split ⍵}¨input

∇Z← GetAreas arr
  i ← 1
  v ← ⍬
  BEGIN_I:
  areas ← {×/1+|⍵-⊃i⌷arr}¨i↓arr
  v ← v,areas
  i ← i + 1
  →(i<⍴arr)⍴BEGIN_I
  v[1⌷⍒v]
∇

GetAreas input

)OFF
