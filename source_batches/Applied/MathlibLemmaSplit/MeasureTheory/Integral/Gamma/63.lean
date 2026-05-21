import Mathlib

/-- Integrability of `‖x‖^q * exp(-‖x‖^p)` over any finite-dimensional normed real vector space. -/
lemma Real.integrable_radial_rpow_exp_neg_rpow_finite_dim
    {p q : ℝ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    (hp : 0 < p) (hq : -((FiniteDimensional.finrank ℝ E : ℝ)) < q) :
    Integrable (fun x : E => ‖x‖ ^ q * Real.exp (-‖x‖ ^ p)) := by
  sorry
