
-/

/-! #### Measure / probability / truncation / integrability -/
lemma memLp_sum_range_of_pairwise_indep_L2
    {Ω} [MeasureSpace Ω]
    {X : ℕ → Ω → ℝ} (hLp : ∀ i, MemLp (X i) 2)
    (hindep : Pairwise (IndepFun on X))
    (N : ℕ) :
    MemLp (fun ω => ∑ i ∈ Finset.range N, X i ω) 2 := by
  sorry

/-! #### More Lᵖ / UniformIntegrable lemmas -/
