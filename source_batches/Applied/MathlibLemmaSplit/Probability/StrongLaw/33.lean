
-/

/-! #### Measure / probability / truncation / integrability -/
lemma variance_add_indep
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X Y : Ω → ℝ) (h : IndepFun X Y) :
    Var[fun ω => X ω + Y ω] = Var[X] + Var[Y] := by
  sorry
