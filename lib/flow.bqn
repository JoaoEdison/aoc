# Control flow functions

# From documentation
# https://mlochbaum.github.io/BQN/doc/control.html


If      ⇐ {𝕏⍟𝕎@}´
IfElse  ⇐ {c‿T‿F: c◶F‿T@}
While   ⇐ {𝕩{𝔽⍟𝔾∘𝔽_𝕣_𝔾∘𝔽⍟𝔾𝕩}𝕨@}´
DoWhile ⇐ {𝕏@ ⋄ While 𝕨‿𝕩}´

Switch  ⇐ {c←⊑𝕩 ⋄ [m,a]←⍉∘‿2⥊1↓𝕩 ⋄ (m⊸⊐⌾<C)◶a@}
