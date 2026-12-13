~ "gh:amatgil/steal-gift" ~ AoCGet

AoCGet 2026 11

Op‼ ← ⨬₂⊙⊸^0⊃(¬⋅^1|⊙⋅∘)∩⋕
S ← ∧◇⍡(
  ⍩°$"acc = acc + _"
  ⍡(Op‼+< ⍩°$"_ if acc < _"
  | Op‼+> ⍩°$"_ if acc > _"
  | +⋕
  )
| ⍩°$"acc = _ - acc_"
  ⍡(Op‼˜-< ⊙⍩°$" if acc < _"
  | Op‼˜-> ⊙⍩°$" if acc > _"
  | ˜-⋕⊙◌
  )
)

⊜□⊸≠@\n
wait≡⌟pool˜S↯ ∞_100000 ⇡₁ ×24÷800 1e11
⧻⊚=2026
