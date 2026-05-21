
-/

/-! #### Measure / probability / truncation / integrability -/
lemma variance_truncation_tendsto_variance
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : Ω → ℝ) (h2 : Integrable (fun ω => (X ω)^2)) :
    Tendsto (fun A : ℝ => Var[truncation X A]) atTop (𝓝 (Var[X])) := by
  sorry
