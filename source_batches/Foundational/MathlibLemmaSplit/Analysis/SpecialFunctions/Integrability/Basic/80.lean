import Mathlib

lemma intervalIntegrable_const_mul_cpow {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {r : ℂ} (c : ℂ)
    (h : 0 ≤ r.re ∨ (0 : ℝ) ∉ [[a, b]]) :
    IntervalIntegrable (fun x : ℝ => c * (x : ℂ) ^ r) μ a b := by
  sorry
