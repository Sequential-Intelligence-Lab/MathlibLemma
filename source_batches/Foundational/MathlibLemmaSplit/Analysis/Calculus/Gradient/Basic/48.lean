import Mathlib

theorem gradientWithin_normSq_real
    [IsROrC 𝕜] (x : F) :
    gradientWithin (fun y : F => ‖y‖^2 : F → 𝕜) s x =
      (2 : 𝕜) • x := by
  sorry
