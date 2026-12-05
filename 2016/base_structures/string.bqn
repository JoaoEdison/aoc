# String functions

# From BQNcrate, https://mlochbaum.github.io/bqncrate/


# 𝕩 string
# 𝕨 character
# Returns string
RemoveLeadingTrailingAndDuplicates ⇐ {𝕨((∨`∧∨⟜«)∘≠/⊢)𝕩}

# 𝕩 array, first element is char to replace and second is the string
# 𝕨 char to be placed
# Returns string
Replace ⇐ {(⊑𝕩)(⊢+=×𝕨-⊣)1⊑𝕩}
