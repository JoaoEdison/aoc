#!/usr/local/bin/apl -s


input ← ⎕FIO[49] 'input'
keyboard ← '  1  ' ' 234 ' '56789' ' ABC ' '  D  '
first ← ⊃,/ (1+⌊(⍴keyboard)÷2) 1

∇ Move dir
  prev ← first
  →(dir='L','R','U')/LEFT, RIGHT, UP
  →((⍴keyboard)=1⌷first)⍴0
  first ← first + (1 0)
  →CHECK
  LEFT:
    →(1=2⌷first)⍴0
    first ← first - (0 1)
    →CHECK
  RIGHT:
    →((⍴keyboard)=2⌷first)⍴0
    first ← first + (0 1)
    →CHECK
  UP:
  →(1=1⌷first)⍴0
  first ← first - (1 0)
  CHECK:
    →((2⌷first)⌷⊃keyboard[1⌷first]≠' ')⍴0
    first ← prev
∇

∇D← Digit line
  Move¨line
  D ← (2⌷first)⌷⊃keyboard[1⌷first]
∇

Digit¨input

)OFF
