import Mathlib

lemma ENNReal.SuccDiffBounded_tsum_le_of_monotone
    {C : ℕ} {u : ℕ → ℕ} {f : ℕ → ℝ≥0∞}
    (hf : ∀ ⦃m n⦄, m ≤ n → f n ≤ f m)
    (h_pos : ∀ n, 0 < u n)
    (hu : Monotone u)
    (hC : SuccDiffBounded C u) :
    ∑' k, f k ≤ ∑ k ∈ Finset.range (u 0), f k +
      ∑' k, (C * (u (k + 1) - u k)) * f (u k) := by
  sorry
