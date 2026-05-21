
-/

/-! #### Measure / probability / truncation / integrability -/
lemma memLp_average (p : ℝ≥0∞) {Ω} [MeasureSpace Ω]
    {E} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E]
    (X : ℕ → Ω → E) (h0 : MemLp (X 0) p) (N : ℕ) :
    MemLp (fun ω => (N : ℝ)⁻¹ • (∑ i ∈ Finset.range N, X i ω)) p := by
  sorry
