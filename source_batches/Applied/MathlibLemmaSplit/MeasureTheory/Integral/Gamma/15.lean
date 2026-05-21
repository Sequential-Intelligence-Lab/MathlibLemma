import Mathlib

/-- Integrability on `(0,∞)` for a power times a Gaussian kernel. -/
lemma Real.integrable_rpow_mul_gaussian_Ioi
    {q : ℝ} :
    Integrable (fun x : ℝ => x ^ q * Real.exp (-(x ^ 2))) (Measure.restrict Measure.real (Set.Ioi 0)) := by
  sorry
