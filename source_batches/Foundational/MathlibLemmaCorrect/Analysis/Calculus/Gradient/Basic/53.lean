import Mathlib

theorem gradient_abs_real
    {f : F → ℝ} (hf : DifferentiableAt ℝ f x) (hx : f x ≠ 0) :
    ∇ (fun y => |f y|) x = sign (f x) • ∇ f x := by
  sorry
