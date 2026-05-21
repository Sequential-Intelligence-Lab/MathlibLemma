import Mathlib

theorem gradient_inv (hf : DifferentiableAt 𝕜 f x) (hx : f x ≠ 0) :
    ∇ (fun y => (f y)⁻¹) x = - (f x)⁻² • ∇ f x := by
  sorry
