import Mathlib

lemma Filter.EventuallyEq.congr_left {α β} {l : Filter α} {f g h : α → β}
    (hfg : f =ᶠ[l] g) :
    (fun x => h (f x)) =ᶠ[l] fun x => h (g x) := by
  sorry
