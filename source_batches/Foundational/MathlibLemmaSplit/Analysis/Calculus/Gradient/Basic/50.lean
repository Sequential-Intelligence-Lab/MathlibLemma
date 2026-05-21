import Mathlib

theorem HasGradientAt.normSq
    [IsROrC 𝕜] :
    HasGradientAt (fun y : F => ‖y‖^2 : F → 𝕜) ((2 : 𝕜) • x) x := by
  sorry
