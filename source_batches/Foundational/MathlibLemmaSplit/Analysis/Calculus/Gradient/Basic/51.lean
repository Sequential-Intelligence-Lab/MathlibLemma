import Mathlib

theorem HasGradientAt.norm
    [IsROrC 𝕜] (hx : x ≠ 0) :
    HasGradientAt (fun y : F => ‖y‖ : F → 𝕜) (‖x‖⁻¹ • x) x := by
  sorry
