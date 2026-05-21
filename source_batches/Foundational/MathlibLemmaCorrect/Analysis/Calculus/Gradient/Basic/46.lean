import Mathlib

theorem HasGradientAt.inner_right (y : F) :
    HasGradientAt (fun x : F => ⟪y, x⟫) (conj (1 : 𝕜) • y) x := by
  sorry
