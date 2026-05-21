import Mathlib

/-- Integrability of `‖x‖^q * exp(-‖x‖^2)` on a complex Hilbert space of finite dimension. -/
lemma Complex.integrable_norm_rpow_exp_neg_norm_sq_finite_dim
    {q : ℝ} {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [FiniteDimensional ℂ E] (hq : -((2 * FiniteDimensional.finrank ℂ E : ℝ)) < q) :
    Integrable (fun x : E => ‖x‖ ^ q * Real.exp (-‖x‖ ^ 2)) := by
  sorry
