#!/usr/local/bin/apl -s


input ← ⎕FIO[49] 'input'
numbers ← 3 3 ⍴ ⍳9
first ← 2 2

∇ Move dir
  →(dir='L','R','U')/LEFT, RIGHT, UP
  →(3=1⌷first)⍴0
  first ← first + (1 0)
  →0
  LEFT:
    →(1=2⌷first)⍴0
    first ← first - (0 1)
    →0
  RIGHT:
    →(3=2⌷first)⍴0
    first ← first + (0 1)
    →0
  UP:
  →(1=1⌷first)⍴0
  first ← first - (1 0)
∇

∇D← Digit line
  Move¨line
  D ← numbers[1⌷first; 2⌷first]
∇

Digit¨input

)OFF
