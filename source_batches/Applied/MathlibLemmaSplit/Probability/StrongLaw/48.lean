
-/

/-! #### Measure / probability / truncation / integrability -/
lemma monotone_sum_of_nonneg {α} [LinearOrder α] [OrderBot α]
    (u : ℕ → α) (h : ∀ n, 0 ≤ u n) :
    Monotone (fun n : ℕ => ∑ k ∈ Finset.range n, u k) := by
  sorry
