import Mathlib

theorem gradient_smul_const (hf : DifferentiableAt 𝕜 f x) (c : 𝕜) :
    ∇ (fun y => c • f y) x = c • ∇ f x := by
  sorry
