# Utilitary functions

# Written by João Manica


# 𝕨 integer
# 𝕩 integer
# Returns array
RangeUntil ⇐ {𝕩+↕𝕨}

# 𝕩 array
# Returns boolean
AllEqual ⇐ {∧´=⟜⊑𝕩}

# 𝕨-smallest value of 𝕩
GetSmallest ⇐ {⊏˜⟜(𝕨⊏⍋)𝕩}

# 𝕩 item
# 𝕨 array
Has ⇐ {∨´𝕨=𝕩}

# 𝕩 integer
# 𝕨 array
# Returns array
Remove ⇐ {(𝕩↑𝕨)∾(𝕩+1)↓𝕨}

# el item
# arr array/set
IdxOf ⇐ {
  arr ← 𝕨
  el ← 𝕩

  /{∨´el=𝕩}¨arr
}
