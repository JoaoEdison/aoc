#!/usr/local/bin/apl -s


input ← ⎕FIO[49] 'input'
input ← ⍎¨input
input ← {⍵[⍒⍵]}¨input
input ← +/{(1⌷⍵)<+/⍵[2 3]}¨input
input

)OFF
