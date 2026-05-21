import Mathlib

lemma Filter.Eventually.and {α} {p q : α → Prop} {f : Filter α}
    (hp : ∀ᶠ x in f, p x) (hq : ∀ᶠ x in f, q x) :
    ∀ᶠ x in f, p x ∧ q x := by
  sorry
