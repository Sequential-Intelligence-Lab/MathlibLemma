
-/

/-! #### Measure / probability / truncation / integrability -/
lemma strong_law_ae_vector_iid
    {Ω E} [MeasureSpace Ω]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [MeasurableSpace E] [BorelSpace E]
    (X : ℕ → Ω → E) (hint : Integrable (X 0))
    (hindep : Pairwise (IndepFun on X))
    (hident : ∀ i, IdentDistrib (X i) (X 0)) :
    ∀ᵐ ω, Tendsto (fun n : ℕ ↦ (n : ℝ)⁻¹ • ∑ i ∈ Finset.range n, X i ω) atTop (𝓝 (𝔼[X 0])) := by
  sorry
