
-/

/-! #### Measure / probability / truncation / integrability -/
lemma variance_sum_Icc_indep
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : ℕ → Ω → ℝ) (a b : ℕ)
    (h : Pairwise (IndepFun on X)) :
    Var[fun ω => ∑ i in Finset.Icc a b, X i ω]
      = ∑ i in Finset.Icc a b, Var[X i] := by
  sorry
