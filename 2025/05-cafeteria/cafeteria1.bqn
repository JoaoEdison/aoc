#!/usr/bin/env bqn
DoWhile‿If ← •Import "../base_structures/flow.bqn"
PartitionEnclose‿Partition ← •Import "../base_structures/apl.bqn"


InInterval ← {
  ranges ← 𝕨
  id ← 𝕩

  i ← 0
  is_in ← 0
  DoWhile {𝕤⋄i<≠ranges}‿{𝕤
    l ← ⊑i⊑ranges
    h ← 1⊑i⊑ranges
    If ((id≥l)∧id≤h)‿{𝕤
      is_in ↩ 1
      i ↩ ≠ranges
    }
    i +↩ 1
  }
  is_in
}

input ← •FLines"input"
input ↩ input PartitionEnclose˜ {0≠≠𝕩}¨input

ranges ← ⊑input
ranges ↩ {•ParseFloat¨'-' Partition 𝕩}¨ranges

ids ← •ParseFloat¨1⊑input

# Part 1
•Show +´{ranges InInterval 𝕩}¨ids
