#!/usr/bin/env apl --script

⍝ Utilitary functions

⍝ Written by João Manica


⍝ ⍺ separator element
⍝ ⍵ array
⍝ Returns array
Split ← {(∊(⍺≠⍵))⊂⍵}

⍝ ⍺ integer < ⍵
⍝ ⍵ integer
⍝ Returns array
Range ← {(⍺-1)+⍳⍵-⍺-1}

⍝ ⍺ integer
⍝ ⍵ integer
⍝ Returns array
RangeUntil ← {¯1+⍵+⍳⍺}

⍝ ⍵ array
⍝ Returns boolean
AllEqual ← {∧/⍵=↑⍵}

⍝ ⍵ item
⍝ ⍺ array
Has ← {∨/⍺=⍵}

⍝ ⍵ integer
⍝ ⍺ set
Take ← {↑(⍵-1)↓⍵↑⍺}

⍝ ⍵ integer
⍝ ⍺ array
Remove ← {((⍵-1)↑⍺),⍵↓⍺}

⍝ el item
⍝ arr array/set
∇Z← arr IdxOf el
  Z ← ⍸{∨/el=⍵}¨arr
∇

⍝ el item
⍝ arr set
∇Z← arr Merge el
  Z ← (∪/el)∪arr ~ el
∇
