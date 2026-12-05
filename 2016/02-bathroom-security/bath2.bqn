#!/usr/bin/env bqn
Switch‿If ← •Import "../base_structures/flow.bqn"


input ← •FLines "input"
keyboard ← "  1  "‿" 234 "‿"56789"‿" ABC "‿"  D  "
first ← (⊑⌊(≢keyboard)÷2)‿0

Move ← {
  dir ← 𝕩
  prev ← first

  Switch ⟨dir
    'D' ⋄ {𝕤⋄
      If (((≢keyboard)-1)≠⊑first)‿{𝕤
        first ↩ first + 1‿0
      }
    }
    'L' ⋄ {𝕤⋄
      If (0≠1⊑first)‿{𝕤
        first ↩ first - 0‿1
      }
    }
    'R' ⋄ {𝕤⋄
      If (((≢keyboard)-1)≠1⊑first)‿{𝕤
        first ↩ first + 0‿1
      }
    }
    'U' ⋄ {𝕤⋄
      If (0≠⊑first)‿{𝕤
        first ↩ first - 1‿0
      }
    }
  ⟩
  If ((1⊑first)⊑(⊑first)⊑keyboard=' ')‿{𝕤
    first ↩ prev
  }
}

Digit ← {
  line ← 𝕩

  Move¨line
  (1⊑first)⊑(⊑first)⊑keyboard
}

•Show Digit¨input
