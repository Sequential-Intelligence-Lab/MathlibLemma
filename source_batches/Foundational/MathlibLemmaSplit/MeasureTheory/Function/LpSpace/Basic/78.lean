import Mathlib

lemma Lp.compLpL_id {α E 𝕜 σ : Type*} [NormedAddCommGroup E]
    [NormedField 𝕜] [NormedField σ] [NormedSpace 𝕜 E] [NormedSpace σ E]
    [RingHomIsometric σ] {p : ℝ≥0∞} {μ : Measure α} :
    (ContinuousLinearMap.id σ E).compLpL (μ := μ) (p := p) =
      ContinuousLinearMap.id σ _ := by
  sorry
