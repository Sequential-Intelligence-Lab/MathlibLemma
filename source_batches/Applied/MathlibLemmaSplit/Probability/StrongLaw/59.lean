
-/

/-! #### Measure / probability / truncation / integrability -/
lemma uniformIntegrable_of_pairwiseIdentDistrib
    {Ω} [MeasureSpace Ω] {E} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    (X : ℕ → Ω → E)
    (hp : 1 ≤ (1 : ℝ≥0∞)) :
    (∀ i j, IdentDistrib (X i) (X j)) →
    (∃ p, 1 ≤ p ∧ p ≠ ∞ ∧ MemLp (X 0) p ∧
      MeasureTheory.UniformIntegrable X p μ) := by
  sorry
