# 2d matrix functions

# From documentation:

# https://mlochbaum.github.io/BQN/doc/replicate.html#indices
IndicesRank2 ⇐ /○⥊⟜(↕≢)


# Written by João Manica:

# 𝕩 2d matrix as an array of arrays
# Returns 2d matrix
PadMatrix ⇐ {
  a ← 𝕩
  >(⋈(2+≢a)⥊0)∾({0∾𝕩∾0}¨a)∾⋈(2+≢a)⥊0
}

# 𝕩 2d matrix as an array of arrays
# Returns 2d matrix
ToMatrix ⇐ {((≠𝕩)‿(≠⊑𝕩))⥊∾𝕩}
