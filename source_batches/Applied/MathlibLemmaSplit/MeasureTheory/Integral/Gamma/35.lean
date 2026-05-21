import Mathlib

/-- A version of the Laplace transform for a radial kernel on `ℂ`. -/
lemma Complex.laplace_transform_norm_rpow_exp_neg
    {p q : ℝ} (hp : 1 ≤ p) (hq : -2 < q) (s : ℝ) (hs : 0 < s) :
    ∫ z : ℂ, ‖z‖ ^ q * Real.exp (-‖z‖ ^ p) * Real.exp (-s * ‖z‖) =
      (2 * Real.pi / p) * Real.Gamma ((q + 2) / p) * (Real.Gamma (q + 2) / (s ^ (q + 2))) := by
  sorry
