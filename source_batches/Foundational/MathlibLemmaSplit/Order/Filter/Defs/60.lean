import Mathlib

lemma Filter.Frequently.and_eventually {α} {f : Filter α} {p q : α → Prop}
    (hp : ∃ᶠ x in f, p x) (hq : ∀ᶠ x in f, q x) :
    ∃ᶠ x in f, p x ∧ q x := by
  sorry
