import Mathlib

theorem gradient_norm
    [IsROrC 𝕜] (hx : x ≠ 0) :
    ∇ (fun y : F => ‖y‖ : F → 𝕜) x = ‖x‖⁻¹ • x := by
  sorry
