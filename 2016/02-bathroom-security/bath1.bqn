#!/usr/bin/env bqn
Switch‿If ← •Import "../base_structures/flow.bqn"


input ← •FLines "input"
numbers ← 3‿3 ⥊ 1+↕9
first ← 1‿1

Move ← {
  dir ← 𝕩

  Switch ⟨dir
    'D' ⋄ {𝕤⋄
      If (2≠⊑first)‿{𝕤
        first ↩ first + 1‿0
      }
    }
    'L' ⋄ {𝕤⋄
      If (0≠1⊑first)‿{𝕤
        first ↩ first - 0‿1
      }
    }
    'R' ⋄ {𝕤⋄
      If (2≠1⊑first)‿{𝕤
        first ↩ first + 0‿1
      }
    }
    'U' ⋄ {𝕤⋄
      If (0≠⊑first)‿{𝕤
        first ↩ first - 1‿0
      }
    }
  ⟩
}

Digit ← {
  line ← 𝕩

  Move¨line
  first ⊑ numbers
}

•Show Digit¨input
