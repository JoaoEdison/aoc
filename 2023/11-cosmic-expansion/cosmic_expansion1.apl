#!/usr/local/bin/apl -s

⍝ Código escrito por João Edison Roso Manica


∇Z←GetDist gal
  Z ← +/⊃+/|{⍵-⊃gal⌷galaxies}¨gal↓galaxies
∇

∇Z←Expand gal
  Z ← (gal[1]++/{gal[1]>⍵}¨emptyl),gal[2]++/{gal[2]>⍵}¨emptyc
∇

input ← ⎕FIO[49] 'input'

mat ← ⍉⊃input
emptyl ← ⍸{∧/⍵='.'}¨input
emptyc ← ⍸{∧/⍵='.'}¨{mat[⍵;]}¨⍳↑⍴mat
galaxies ← ⍸'.'≠⊃input

galaxies ← Expand¨galaxies
+/GetDist¨⍳⍴galaxies

)OFF
