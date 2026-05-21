import Mathlib

/-- A complex-analytic dependence of the integral kernel in a strip of parameters. -/
lemma Complex.holomorphic_param_integral_norm_rpow_exp_neg
    {p : ℝ} (hp : 1 ≤ p) :
    ∀ (Ω : Set ℂ), IsOpen Ω →
      (∀ z ∈ Ω, -2 < z.re) →
      HolomorphicOn ℂ (fun z : ℂ =>
        ∫ x : ℂ, ‖x‖ ^ (z.re) * Real.exp (-‖x‖ ^ p)) Ω := by
  sorry
