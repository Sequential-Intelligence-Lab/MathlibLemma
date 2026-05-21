
-/

/-! #### Measure / probability / truncation / integrability -/
lemma sum_Ioo_inv_pow_le {c : ℝ} (hc : 1 < c) :
    ∃ C > 0, ∀ N, ∑ k ∈ Finset.Ioo N (2*N), (1 / (c^k)^2 : ℝ) ≤ C / (N^2) := by
  sorry
