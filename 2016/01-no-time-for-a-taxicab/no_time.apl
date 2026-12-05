#!/usr/local/bin/apl -s

)COPY ../base_structures/utils.apl


input ← ',' Split ⍞

direction ← 0
position ← 0 0
history ← ⍬
first ← ⍬
∇ CountOffset step
  count ← step⊂⍨step∊'0123456789'
  count ← ⍎¨count
  →(('R'=2⌷step)∨'R'=1⌷step)⍴RIGHT
    direction ← direction-1
    →(direction<0)⍴MINUS
  →ENDIF
  MINUS:
    direction ← 3
    →ENDIF
  RIGHT:
    direction ← 4|direction+1
  ENDIF:
  →(direction=0,1,2)/ZERO, ONE, TWO
  new ← {position-⍵}¨0∘.,⍳count
  position ← position - (0 1)×count
  →POST_COND
  ZERO:
    new ← {position+⍵}¨(⍳count)∘.,0
    position ← position + (1 0)×count
    →POST_COND
  ONE:
    new ← {position+⍵}¨0∘.,⍳count
    position ← position + (0 1)×count
    →POST_COND
  TWO:
    new ← {position-⍵}¨(⍳count)∘.,0
    position ← position - (1 0)×count
    →POST_COND
  POST_COND:
    found ← new∩history
    →(0<≢found)⍴FOUND
    history ← history ∪ new
    →0
  FOUND:
    →(≢first)⍴0
    first ← found
∇

CountOffset¨input
+/|position
1⌷+/|⊃first

)OFF
