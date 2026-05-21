
-/

/-! #### Measure / probability / truncation / integrability -/
lemma variance_truncation_le_variance {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : Ω → ℝ) (A : ℝ) :
    Var[truncation X A] ≤ Var[X] := by
  sorry
