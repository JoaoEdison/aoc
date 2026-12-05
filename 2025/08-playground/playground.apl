#!/usr/local/bin/apl -s

)COPY ../base_structures/util.apl


input ← ⎕FIO[49] 'input'

⍝ Transforma os pontos em vetores
input ← {⍎¨',' Split ⍵}¨input

⍝ Computa a distância para todos os vizinhos de coord
⍝ siblings arr
⍝ coor v
∇Z←siblings distances coord
  Z ← {0.5*⍨+/2*⍨coord-⍵}¨siblings
∇

⍝ Assume que (≢v)=≢∪v
∇Z← OrderArests mtx
  i ← 1
  v ← ⍬
  BEGIN_I:
  v ← v,i↓⊃mtx[i]
  i ← i + 1
  →(i<⍴mtx)⍴BEGIN_I
  Z ← v[⍋v]
∇

∇ mtx Part1 arests
  i ← 1
  circuits ← ⍬
  BEGIN:
    nodes ← ⊃1⌷⍸⊃mtx=arests[i]
    nodex ← 1⌷nodes
    nodey ← 2⌷nodes
    →(1≥⍴circuits)⍴HAS
    has_nodex ← ∨/{∨/⍵}¨circuits=nodex
    has_nodey ← ∨/{∨/⍵}¨circuits=nodey
    →CHECK
    HAS:
      has_nodex ← ∨/⊃circuits Has nodex
      has_nodey ← ∨/⊃circuits Has nodey
    CHECK:
      →(has_nodex∧has_nodey)⍴MERGE
      →((~has_nodex)∧~has_nodey)⍴NEW_SET
      →(has_nodey)⍴INSERT_X
      el ← nodey
      idx ← circuits IdxOf nodex
      INSERT:
        newv ← el∪circuits Take idx
        circuits ← (idx↓circuits),(⊂newv),(idx-1)↑circuits
        →INC
      INSERT_X:
        el ← nodex
        idx ← circuits IdxOf nodey
      →INSERT
      ⍝ Has some of the nodes
      MERGE:
        idx ← circuits Take circuits IdxOf nodex
        idy ← circuits Take circuits IdxOf nodey
        circuits ← circuits Merge idx idy
      →INC
      NEW_SET:
        circuits ← circuits∪(⊂nodes)
      INC:
        i ← i + 1
        →(i≤≢arests)⍴BEGIN
  length ← {≢⍵}¨circuits
  ×/3↑length[⍒length]
∇

∇ mtx Part2 arests
  i ← 1
  circuits ← ⍬
  last ← 0
  BEGIN:
    nodes ← ⊃1⌷⍸⊃mtx=arests[i]
    nodex ← 1⌷nodes
    nodey ← 2⌷nodes
    →(1≥⍴circuits)⍴HAS
    has_nodex ← ∨/{∨/⍵}¨circuits=nodex
    has_nodey ← ∨/{∨/⍵}¨circuits=nodey
    →CHECK
    HAS:
      has_nodex ← ∨/⊃circuits Has nodex
      has_nodey ← ∨/⊃circuits Has nodey
    CHECK:
      →(has_nodex∧has_nodey)⍴MERGE
      →((~has_nodex)∧~has_nodey)⍴NEW_SET
      →(has_nodey)⍴INSERT_X
      el ← nodey
      idx ← circuits IdxOf nodex
      INSERT:
        newv ← el∪circuits Take idx
        circuits ← (idx↓circuits),(⊂newv),(idx-1)↑circuits
        →INC
      INSERT_X:
        el ← nodex
        idx ← circuits IdxOf nodey
      →INSERT
      ⍝ Has some of the nodes
      MERGE:
        idx ← circuits Take circuits IdxOf nodex
        idy ← circuits Take circuits IdxOf nodey
        circuits ← circuits Merge idx idy
      →INC
      NEW_SET:
        circuits ← circuits∪(⊂nodes)
      INC:
        i ← i + 1
        →((≢mtx)≠≢↑circuits)⍴IF
          last ← ×/{1⌷⍵}¨input[nodes]
          last
          →0
        IF:
          →(i≤≢arests)⍴BEGIN
∇

mtx_dists ← {input distances ⍵}¨input
arests ← OrderArests mtx_dists
thousand ← arests[⍳1000]
mtx_dists Part1 thousand
mtx_dists Part2 arests

)OFF
