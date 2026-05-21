import Mathlib

theorem gradient_neg (hf : DifferentiableAt 𝕜 f x) :
    ∇ (fun y => - f y) x = - ∇ f x := by
  sorry
