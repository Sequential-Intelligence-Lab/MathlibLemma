import Mathlib

theorem gradient_normSq_real
    [IsROrC 𝕜] (x : F) :
    ∇ (fun y : F => ‖y‖^2 : F → 𝕜) x = (2 : 𝕜) • x := by
  sorry
