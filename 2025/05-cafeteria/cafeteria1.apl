#!/usr/local/bin/apl -s

)COPY ../base_structures/util.apl


∇Z← ranges InInterval id
  i ← 1
  BEGIN:
    l ← 1⌷⊃i⌷ranges
    →(id<l)⍴END
    h ← 2⌷⊃i⌷ranges
    →(id>h)⍴END
    Z ← 1
    →0
    END:
    i ← i + 1
    →(i≤≢ranges)⍴BEGIN
  Z ← 0
∇

input ← ⎕FIO[49] 'input'
input ← input⊂⍨{0≠≢⍵}¨input

ranges ← ⊃1⌷input
ranges ← {⍎¨'-' Split ⍵}¨ranges

ids ← ⍎¨⊃2⌷input

⍝ Part 1
+/{ranges InInterval ⍵}¨ids

)OFF
