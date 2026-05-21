import Mathlib

lemma ENNReal.tsum_condensed_eq_zero_iff
    {f : ℕ → ℝ≥0∞}
    (hf : ∀ ⦃m n⦄, 1 ≤ m → m ≤ n → f n ≤ f m) :
    (∑' k, (2 : ℕ) ^ k * f (2 ^ k) = 0) ↔ (∀ n, f n = 0) := by
  sorry
