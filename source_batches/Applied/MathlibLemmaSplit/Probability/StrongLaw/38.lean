
-/

/-! #### Measure / probability / truncation / integrability -/
lemma strong_law_ae_real_iid
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : ℕ → Ω → ℝ) (hint : Integrable (X 0))
    (hindep : IndepFunSeq X)
    (hident : ∀ i, IdentDistrib (X i) (X 0)) :
    ∀ᵐ ω, Tendsto (fun n : ℕ => (∑ i ∈ Finset.range n, X i ω) / n) atTop (𝓝 (𝔼[X 0])) := by
  sorry
