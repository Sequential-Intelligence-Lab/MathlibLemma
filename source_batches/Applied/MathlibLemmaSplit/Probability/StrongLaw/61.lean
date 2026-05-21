
-/

/-! #### Measure / probability / truncation / integrability -/
lemma simpleFunc_nearestPt_L1_converges
    {Ω E} [MeasureSpace Ω]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [MeasurableSpace E] [BorelSpace E]
    (X : Ω → E) (hX : Integrable X) :
    ∃ (φ : ℕ → MeasureTheory.SimpleFunc Ω E),
      (∀ n, (φ n).Integrable) ∧
      Tendsto (fun n => ∫ ω, ‖X ω - φ n ω‖ ∂μ) atTop (𝓝 0) := by
  sorry
