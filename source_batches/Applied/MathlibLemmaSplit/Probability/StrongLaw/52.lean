
-/

/-! #### Measure / probability / truncation / integrability -/
lemma map_truncation_eq_restrict_Ioc
    {Ω} [MeasureSpace Ω] (X : Ω → ℝ) :
    Measure.map (truncation X 1) ℙ =
      (Measure.map X ℙ) ⟂ Set.Ioc (-1 : ℝ) 1 := by
  sorry
