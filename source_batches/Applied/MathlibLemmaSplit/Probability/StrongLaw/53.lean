
-/

/-! #### Measure / probability / truncation / integrability -/
lemma ae_stronglyMeasurable_iff_of_isProbability
    {Ω E} [MeasureSpace Ω] [NormedAddCommGroup E]
    [MeasurableSpace E] [BorelSpace E]
    (X : Ω → E) :
    AEStronglyMeasurable X ℙ ↔
      ∃ f : Ω → E, StronglyMeasurable f ∧ X =ᵐ[ℙ] f := by
  sorry
