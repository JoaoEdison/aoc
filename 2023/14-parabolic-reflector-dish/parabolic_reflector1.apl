#!/usr/local/bin/apl -s

⍝ Código escrito por João Edison Roso Manica


getIdxOf ← {⍸⊃⍵=⍺}

getLRock ← {¯2↑∊((⍺[;2]=2⌷rock)∧⍺[;1]<1⌷rock)⊂⍵}

input ← ⎕FIO[49] 'input'

cubes ← input getIdxOf '#'
cubeMtx ← ⊃cubes
positions ← ⍬
∇Tilt rock
  →(1<1⌷rock)⍴L0
    positions ← positions,⊂rock
    →0
  L0:
    posMtx ← ((⍴positions),2)⍴⊃positions
    lround ← posMtx getLRock positions
    lcube ← cubeMtx getLRock cubes
    positions ← positions,⊂((1+(1⌷lround)⌈1⌷lcube),2⌷rock)
∇

Tilt ¨ input getIdxOf 'O'
⊃+/{1+(⍴input)-1⌷⍵}¨positions

)OFF
