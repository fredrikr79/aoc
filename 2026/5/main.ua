# Experimental!
~ "gh:amatgil/steal-gift" ~ AoCGet

Input ← AoCGet 2026 5

C ← ⍡(
  ∘ ⍩°$"id"
| ⍥⋅"0"=₀⊸⧻↘¯1 ⍩°$"[bksp]"
| /◇⍜⇌⊂⍜⋕(⍥⋅[0]=₀⊸⧻⊥₈) ⍩°$"[oct]"
| ⍜▽≡⌟◌∪⌟⊸∊⊢ ⍩°$"[_->_]"
| ⍜∩⋕(⌊÷) ⍩°$"[/_]"
| ⍜∩⋕× ⍩°$"[*_]"
| ◌⍜⇌°⬚@0↙˜⊂ ⍩°$"[_]"
| "something wrong")

C′ ← memo(⨬₂>₄⊸⧻⊸C)

A ← ⊜□⊸≠@\s Input

$part₁ /+⋕◴⍚(∧◇C⊙"0")⧅≠3▽3⊂□"id"A
$part₂ /+⋕ ⍥(◴♭⊞⍜∩°□C′A)∞{"0"}
