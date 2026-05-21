
-/

/-! #### Measure / probability / truncation / integrability -/
lemma strong_law_ae_real_nonneg
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : ℕ → Ω → ℝ) (hint : Integrable (X 0))
    (hindep : Pairwise (IndepFun on X))
    (hident : ∀ i, IdentDistrib (X i) (X 0))
    (hnonneg : ∀ i ω, 0 ≤ X i ω) :
    ∀ᵐ ω, Tendsto (fun n : ℕ => (∑ i ∈ Finset.range n, X i ω) / n) atTop (𝓝 (𝔼[X 0])) := by
  sorry
