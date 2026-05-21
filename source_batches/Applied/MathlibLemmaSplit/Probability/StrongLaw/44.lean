
-/

/-! #### Measure / probability / truncation / integrability -/
lemma tendsto_sum_range_div_n_of_tendsto_zero
    {α} [NormedAddCommGroup α] {u : ℕ → α}
    (h : Tendsto u atTop (𝓝 0)) :
    Tendsto (fun n : ℕ => (∑ k ∈ Finset.range n, u k) / (n : ℝ)) atTop (𝓝 0) := by
  sorry
