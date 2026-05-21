
-/

/-! #### Measure / probability / truncation / integrability -/
lemma variance_scaling {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : Ω → ℝ) (c : ℝ) :
    Var[fun ω => c * X ω] = (c^2) * Var[X] := by
  sorry
