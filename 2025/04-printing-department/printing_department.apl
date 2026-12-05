#!/usr/local/bin/apl -s

)COPY ../base_structures/2d.apl
)COPY ../base_structures/util.apl


range ← ¯2+⍳3
range ← range ∘., range
⍝ Get surrounding coordinates of 'coord'.
⍝ Returns an array
∇N← NeighborsCoord coord
  N ← ,{coord+⍵}¨range
∇

⍝ Bring the neighbors of 'coord'.
⍝ Returns an array with the type of elements of A.
∇N← A Neighbors coord
  N ← {A[1⌷⍵; 2⌷⍵]}¨NeighborsCoord coord
∇

⍝ Returns a boolean mask of that in 'coords' that meet the criterion given A.
∇Z← A Criterion coords
  Z ← 4≥{+/A Neighbors ⍵}¨coords
∇

∇sum← Remove A
  sum ← 0
  ⍝ First find in all nodes.
  state ← ⍸A
  already ← ⍬
  START:
    ⍝ Select that can be removed.
    to_remove ← (A Criterion state)/state
    ⍝ If can't remove anything, then quit.
    →(0=≢to_remove)⍴0
    ⍝ Sum total nodes removed.
    sum ← sum + ≢to_remove
    ⍝ Remove the nodes in the grid, it could be a set.
    ⊣{A[1⌷⍵; 2⌷⍵] ← 0}¨to_remove
    ⍝ Add removed nodes to already set.
    already ← to_remove∪already
    ⍝ Get those surrounding the nodes that were removed and flatten.
    state ← ⊃,/NeighborsCoord¨to_remove
    ⍝ Get only those that can be removed, without duplicates.
    state ← ∪state/⍨{A[1⌷⍵; 2⌷⍵]}¨state
    ⍝ Remove nodes already visited.
    state ← state~already
    →START
∇

input ← ⎕FIO[49] 'input'
grid ← '@'=⊃input
padded ← PadMatrix grid

⍝ Part 1
+/padded Criterion ⍸padded
⍝ Part 2
Remove padded

)OFF
