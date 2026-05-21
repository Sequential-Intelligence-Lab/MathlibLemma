import Mathlib

theorem HasGradientAt.inner_const_left (y : F) :
    HasGradientAt (fun x : F => ⟪y, x⟫) (IsROrC.conj (1 : 𝕜) • y) x := by
  sorry
