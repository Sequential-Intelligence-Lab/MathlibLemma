import Mathlib

theorem gradient_complex_oneDim_eq
    {g : ℂ → ℂ} (hg : DifferentiableAt ℂ g u) :
    ∇ g u = starRingEnd ℂ (deriv g u) := by
  sorry
