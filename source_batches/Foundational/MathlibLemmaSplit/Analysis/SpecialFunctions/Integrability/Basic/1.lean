import Mathlib

lemma intervalIntegrable_pow_of_nonpos {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (n : ℕ) (h : b ≤ a) :
    IntervalIntegrable (fun x => x ^ n) μ a b := by
  sorry
