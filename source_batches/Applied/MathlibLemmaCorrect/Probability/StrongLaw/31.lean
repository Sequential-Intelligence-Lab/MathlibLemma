
-/

/-! #### Measure / probability / truncation / integrability -/
lemma variance_sum_pairwise_indep
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : ℕ → Ω → ℝ) (n : ℕ)
    (hindep : Pairwise (IndepFun on X))
    (hvar : ∀ i, Var[X i] < ∞)
    (hLp : ∀ i, MemLp (X i) 2) :
    Var[fun ω => ∑ i ∈ Finset.range n, X i ω]
      = ∑ i ∈ Finset.range n, Var[X i] := by
  sorry
