#!/usr/bin/env bqn
RemoveLeadingTrailingAndDuplicates‿Replace ← •Import "../base_structures/string.bqn"


input ← •FLines "input"
input ↩ {•BQN '‿' Replace ' '‿(' ' RemoveLeadingTrailingAndDuplicates 𝕩)}¨input
input ↩ ∨¨input
input ↩ +´{(⊑𝕩)<(2⊑𝕩)+1⊑𝕩}¨input
•Show input
