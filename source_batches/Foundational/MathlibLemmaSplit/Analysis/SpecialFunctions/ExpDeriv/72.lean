import Mathlib

theorem Complex.exp_preimage_real_interval (a b : ℝ) :
    Complex.exp ⁻¹' {z : ℂ | z.re ∈ Set.Icc a b} =
      {z : ℂ | z.re ∈ Set.Icc (Real.log a) (Real.log b)} := by
  sorry
