#!/usr/bin/env bqn
ToMatrix‿IndicesRank2 ← •Import "../base_structures/2d.bqn"
⟨While⟩ ← •Import "../base_structures/flow.bqn"
Intersection‿Without‿Union ← •Import "../base_structures/apl.bqn"


input ← •FLines"input"
grid ← ToMatrix input

Simulate ← {
  beams ← 𝕩
  splitters ← 𝕨
  count ← 0

  While {𝕤⋄0<≠beams}‿{𝕤
    # Move beams
    beams ↩ {1‿0+𝕩}¨beams
    splitted ← splitters Intersection beams
    count +↩ ≠splitted
    beams ↩ beams Without splitted
    # Divide splitted beams
    splitted ↩ ({𝕩+0‿1}¨splitted)∾{𝕩-0‿1}¨splitted
    beams ↩ ⍷beams Union splitted
    # If touched margin, then vanishes
    beams ↩ beams/˜{⊑𝕩≠⊑≢grid}¨beams
  }
  count
}

start ← IndicesRank2 'S'=grid
splitters ← IndicesRank2 '^'=grid

•Show splitters Simulate start
