import Mathlib

theorem HasGradientWithinAt.mono
    {t : Set F} (h : HasGradientWithinAt f f' t x) (hst : s ⊆ t) :
    HasGradientWithinAt f f' s x := by
  sorry
