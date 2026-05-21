
-/

/-! #### Measure / probability / truncation / integrability -/
lemma strong_law_ae_L1
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    {E} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [MeasurableSpace E] [BorelSpace E]
    (X : ℕ → Ω → E) (hLp : MemLp (X 0) 1)
    (hindep : Pairwise (IndepFun on X))
    (hident : ∀ i, IdentDistrib (X i) (X 0)) :
    ∀ᵐ ω, Tendsto (fun n : ℕ ↦ (n : ℝ)⁻¹ • ∑ i ∈ Finset.range n, X i ω) atTop (𝓝 (𝔼[X 0])) := by
  sorry
