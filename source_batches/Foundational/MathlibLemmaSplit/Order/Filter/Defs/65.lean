import Mathlib

lemma Filter.EventuallyEq.trans {α β} {l : Filter α} {f g h : α → β}
    (hfg : f =ᶠ[l] g) (hgh : g =ᶠ[l] h) :
    f =ᶠ[l] h := by
  sorry
