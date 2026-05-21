import Mathlib

lemma Filter.EventuallyEq.symm {α β} {l : Filter α} {f g : α → β}
    (hfg : f =ᶠ[l] g) :
    g =ᶠ[l] f := by
  sorry
