import Mathlib

lemma Filter.Eventually.filter_mono {α} {p : α → Prop} {f g : Filter α}
    (hfg : f ≤ g) (hp : ∀ᶠ x in g, p x) :
    ∀ᶠ x in f, p x := by
  sorry
