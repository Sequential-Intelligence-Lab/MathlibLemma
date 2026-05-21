import Mathlib

theorem gradient_comp_real
    {h : 𝕜 → 𝕜} (hh : DifferentiableAt 𝕜 h (f x))
    (hf : DifferentiableAt 𝕜 f x) :
    ∇ (fun y => h (f y)) x = (deriv h (f x)) • ∇ f x := by
  sorry
