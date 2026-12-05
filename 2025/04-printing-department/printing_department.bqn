#!/usr/bin/env bqn
Union‿Without ← •Import "../base_structures/apl.bqn"
⟨While⟩ ← •Import "../base_structures/flow.bqn"
PadMatrix‿IndicesRank2 ← •Import "../base_structures/2d.bqn"


range ← ¯1+↕3
range ↩ ⋈⌜˜ range
# Get surrounding coordinates of 𝕩
# Returns an array
NeighborsCoord ← {
  coord ← 𝕩
  ⥊{coord+𝕩}¨range
}
 
# Bring the neighbors of 𝕩.
# Returns an array of coordinates that aren't in 𝕨.
Neighbors ← {
  (NeighborsCoord 𝕩) Without 𝕨
}

# Returns a boolean mask of that in 𝕩 that meet the criterion given 𝕨.
Criterion ← {
  coords ← 𝕩
  already ← 𝕨
  4≥{≠already Neighbors 𝕩}¨coords
}

Remove ← {
  state ← 𝕩
  already ← 𝕨
  # Select those that can be removed.
  to_remove ← (already Criterion state)/state
  sum ← ≠to_remove
  # If can't remove anything, then quit.
  While {𝕤⋄0<≠to_remove}‿{𝕤
    # Add removed nodes to already set.
    already ↩ to_remove Union already
    # Get those surrounding the nodes that were removed.
    # Flatten and remove duplicates.
    state ↩ ⍷∾{already Neighbors 𝕩}¨to_remove
    # Select those that can be removed.
    to_remove ↩ (already Criterion state)/state
    sum +↩ ≠to_remove
  }
  sum
}

input ← •FLines"input"
input ↩ '@'=input
padded ← PadMatrix input

# First find in all nodes.
state ← IndicesRank2 padded
already ← IndicesRank2 ¬padded
# Part 1
•Show +´already Criterion state
# Part 2
•Show already Remove state
