
-/

/-! #### Measure / probability / truncation / integrability -/
lemma sum_range_inv_pow_sq_le
    {c : ℝ} (hc : 1 < c) :
    ∃ C > 0, ∀ n, ∑ k ∈ Finset.range n, (1 / (c^k)^2 : ℝ) ≤ C := by
  sorry
