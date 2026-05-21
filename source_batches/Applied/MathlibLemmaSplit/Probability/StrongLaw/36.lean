
-/

/-! #### Measure / probability / truncation / integrability -/
lemma sum_variance_bound_L2
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    {X : ℕ → Ω → ℝ} (hLp : ∀ i, MemLp (X i) 2)
    (hindep : Pairwise (IndepFun on X)) :
    ∀ N, ∑ n ∈ Finset.range N, Var[X n] ≤
      ∫ ω, (∑ n ∈ Finset.range N, (X n ω)^2) ∂ℙ := by
  sorry

/-! #### Strong law variants / special cases -/
