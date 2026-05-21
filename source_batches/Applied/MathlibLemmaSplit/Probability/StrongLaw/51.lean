
-/

/-! #### Measure / probability / truncation / integrability -/
lemma tendsto_sum_truncation_div_n
    {Ω} [MeasureSpace Ω] [IsProbabilityMeasure (ℙ : Measure Ω)]
    (X : ℕ → Ω → ℝ) (hint : Integrable (X 0))
    (hident : ∀ i, IdentDistrib (X i) (X 0)) :
    Tendsto (fun n : ℕ =>
      ∫ ω, (∑ i ∈ Finset.range n, truncation (X i) i ω) / n ∂ℙ) atTop (𝓝 𝔼[X 0]) := by
  sorry

/-! #### Miscellaneous measure-theoretic lemmas -/
