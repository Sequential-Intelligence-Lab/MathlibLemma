
-/

/-! #### Measure / probability / truncation / integrability -/
lemma uniformIntegrable_of_identDistrib_family
    {Ω} [MeasureSpace Ω] {E} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    {p : ℝ≥0∞} (hp : 1 ≤ p) (hp' : p ≠ ∞)
    (X : ℕ → Ω → E) (h0 : MemLp (X 0) p)
    (hident : ∀ i, IdentDistrib (X i) (X 0)) :
    MeasureTheory.UniformIntegrable (fun n => X n) p μ := by
  sorry
