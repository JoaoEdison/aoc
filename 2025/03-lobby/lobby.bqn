#!/usr/bin/env bqn
⟨IfElse⟩ ← •Import "../base_structures/flow.bqn"


N2GreatestPossibleNumber ← {
  greater_idx ← ⊑⍒𝕩
  greater ← greater_idx⊑𝕩
  sec_greater_idx ← 1⊑⍒𝕩
  sec_greater ← sec_greater_idx⊑𝕩

  n ← 𝕩
  IfElse (greater_idx<sec_greater_idx)‿{𝕤
    greater‿sec_greater‿sec_greater_idx
  }‿{𝕤
    IfElse ((greater=sec_greater)∨(greater_idx+1)=≠n)‿{𝕤
      sec_greater‿greater‿greater_idx
    }‿{𝕤
      sec_greater_idx ← greater_idx+1+⊑⍒(greater_idx+1)↓n
      sec_greater ← sec_greater_idx⊑n
      greater‿sec_greater‿sec_greater_idx
    }
  }
}

GreatestPossibleNumber ← {
  d ← 𝕨
  n ← 𝕩
  IfElse (d>0)‿{𝕤
    ni ← (2-d)↓n
    greatest2 ← N2GreatestPossibleNumber ni
    (¯1↓greatest2)∾((d-2) GreatestPossibleNumber (1+¯1⊑greatest2)↓n)
  }‿{𝕤
    ⟨⟩
  }
}

input ← •FLines"input"

# Part 1
•Show +´ {•ParseFloat ¯1↓𝕩}¨N2GreatestPossibleNumber¨input
# Part 2
digits ← 12
•Show +´ •ParseFloat¨digits GreatestPossibleNumber¨input
