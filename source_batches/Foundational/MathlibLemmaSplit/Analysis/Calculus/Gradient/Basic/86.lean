import Mathlib

theorem HasGradientAt.norm
    (h : HasGradientAt f f' x) :
    HasDerivAt (fun y => ‖f y‖) (‖f x‖⁻¹ * re (inner 𝕜 f' (f x))) x := by
  sorry
