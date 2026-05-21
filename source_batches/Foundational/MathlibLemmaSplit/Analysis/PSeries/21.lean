import Mathlib

lemma ENNReal.tsum_schlomilch_le_tsum
    {C : ℕ} {u : ℕ → ℕ} {f : ℕ → ℝ≥0∞}
    (hf : ∀ ⦃m n⦄, 1 < m → m ≤ n → f n ≤ f m)
    (h_pos : ∀ n, 0 < u n)
    (h_nonneg : ∀ n, 0 ≤ f n)
    (hu : Monotone u)
    (h_succ_diff : SuccDiffBounded C u) :
    ∑' k, (u (k + 1) - u k) * f (u k) ≤ C * ∑' k, f k + (u 1 - u 0) * f (u 0) := by
  sorry
