#!/usr/local/bin/apl -s

)COPY ../../lib/utils.apl


∇Z← GeneratePassword password_parameters
  seed ← ↑⊃1⌷password_parameters
  password_start ← ⍎↑⊃2⌷password_parameters
  password_length ← ⍎↑⊃3⌷password_parameters
  i ← 1
  BEGIN:
    →((≢seed)≥password_start+password_length)⍴END
      slice ← ⊖i↑(i-1)↓seed
      seed ← seed,slice
      i ← i + 1
      →BEGIN
    END:
  Z ← password_length↑(password_start-1)↓seed
∇

input ← ⎕FIO[49] 'input'
password_parameters ← {¯1↑⍵}¨{' ' Split ⍵}¨input
GeneratePassword password_parameters

)OFF
