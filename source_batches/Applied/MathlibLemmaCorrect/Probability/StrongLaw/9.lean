
-/

/-! #### Measure / probability / truncation / integrability -/
lemma memLp_truncation_mono {α} [MeasurableSpace α] {μ : Measure α} (f : α → ℝ)
    {p : ℝ≥0∞} (A B : ℝ) (hf : MemLp f p μ) (hAB : |A| ≤ |B|) :
    MemLp (truncation f A) p μ → MemLp (truncation f B) p μ := by
  sorry
