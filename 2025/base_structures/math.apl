#!/usr/bin/env apl --script

⍝ Mathematical functions

⍝ Written by João Manica


⍝ ⍵ integer >= 0
⍝ Returns integer
NumDigits ← {1+⌊10⍟⍵}

⍝ n integer >= 1
⍝ Returns array
∇dividers← Dividers n;ion
  →(n>1)⍴GT1
  dividers ← ∊1
  →0
  GT1: 
    ion ← ⍳⌊n÷2
    dividers ← ion[⍸0={⍵|n}ion]
∇
