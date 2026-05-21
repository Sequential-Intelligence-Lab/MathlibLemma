
-/

/-! #### Measure / probability / truncation / integrability -/
lemma isLittleO_sum_range_of_summable
    {α} [NormedAddCommGroup α] (u : ℕ → α)
    (hs : Summable u) :
    (fun n : ℕ => ∑ k ∈ Finset.range n, u k) =o[atTop] fun n : ℕ => (n : ℝ) := by
  sorry
