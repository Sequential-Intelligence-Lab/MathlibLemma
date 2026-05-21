import Mathlib

lemma Filter.Eventually.curry {α β} (f : Filter α) (g : Filter β)
    (p : α × β → Prop) :
    (∀ᶠ x in Filter.curry f g, p x) ↔
      ∀ᶠ a in f, ∀ᶠ b in g, p (a, b) := by
  sorry
