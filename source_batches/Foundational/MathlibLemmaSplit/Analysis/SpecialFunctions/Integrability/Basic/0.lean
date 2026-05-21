import Mathlib

lemma intervalIntegrable_pow_of_nonneg {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (n : ℕ) (h : a ≤ b) :
    IntervalIntegrable (fun x => x ^ n) μ a b := by
  sorry
