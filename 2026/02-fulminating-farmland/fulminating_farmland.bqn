#!/usr/bin/env bqn
If‿While‿IfElse ← •Import "../../lib/flow.bqn"
⟨Remove⟩ ← •Import "../../lib/utils.bqn"


waypoints ← "roygbv"
program ← ⊑•FLines"input"

last_waypoint ← 'r'
Follow ← {
  instruction ← 𝕩
  distance ← (waypoints⊐instruction)-waypoints⊐last_waypoint
  last_waypoint ↩ instruction
  If (distance≤0)‿{𝕤
    distance +↩ ≠waypoints
  }
  distance
}

Rearrange ← {
  arrange ← 𝕩
  reference ← 'r'
  sum ← 0
  While {𝕤⋄1≤≠arrange}‿{𝕤
    far ← 0‿0
    i ← 0
    While {𝕤⋄(i<≠arrange)}‿{𝕤
      last_waypoint ↩ reference
      distance ← Follow i⊏arrange
      If ((⊑far)<distance)‿{𝕤
        far ↩ distance‿i
      }
      i +↩ 1
    }
    sum +↩ ⊑far
    idx ← 1⊏far
    reference ↩ idx⊏arrange
    arrange ↩ arrange Remove idx
  }
  sum
}


# Part one:
•Show ⊑+´Follow¨program
# Part two:
•Show ⊑Rearrange program
