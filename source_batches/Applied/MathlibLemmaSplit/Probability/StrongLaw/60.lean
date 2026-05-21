
-/

/-! #### Measure / probability / truncation / integrability -/
lemma tendsto_inMeasure_iff_tendsto_ae
    {Ω} [MeasureSpace Ω] {E} [MeasurableSpace E] [TopologicalSpace E]
    [SecondCountableTopology E]
    (X : ℕ → Ω → E) (Y : Ω → E) :
    (Tendsto (fun n => X n) atTop (MeasureTheory.inMeasure μ Y) ↔
      ∀ᵐ ω ∂μ, Tendsto (fun n => X n ω) atTop (𝓝 (Y ω))) := by
  sorry

/-! #### Extra: simple function approximation lemmas -/
