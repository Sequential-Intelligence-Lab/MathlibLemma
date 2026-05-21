import Mathlib

/-- An expression of the integral of a radial function in a finite-dimensional space. -/
lemma Real.integral_radial_finite_dim
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    (f : ℝ → ℝ) :
    ∃ C > (0 : ℝ),
      ∫ x : E, f ‖x‖ =
        C * ∫ r in Set.Ioi (0 : ℝ), r ^ (FiniteDimensional.finrank ℝ E - 1) * f r := by
  sorry
