# Mathematical functions

# Written by João Manica

⟨IfElse⟩ ← •Import "../../lib/flow.bqn"


# 𝕩 integer >= 0
# Returns integer
NumDigits ⇐ {1+⌊0.000000001+10⋆⁼𝕩}

# 𝕩 integer >= 1
# Returns array
Dividers ⇐ {
  n ← 𝕩

  IfElse (n>1)‿{𝕤
    ran ← 1+↕⌊n÷2
    (/{0=𝕩|n}¨ran)⊏ran
  }‿{𝕤
    ⋈1
  }
}
