import Mathlib

lemma ENNReal.tsum_schlomilch_ge_zero
    {u : ℕ → ℕ} {f : ℕ → ℝ≥0∞}
    (h_nonneg : ∀ n, 0 ≤ f n) :
    0 ≤ ∑' k, (u (k + 1) - u k) * f (u k) := by
  sorry
