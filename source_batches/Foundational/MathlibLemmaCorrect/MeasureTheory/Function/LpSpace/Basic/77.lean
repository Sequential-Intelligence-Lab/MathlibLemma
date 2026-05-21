import Mathlib

lemma Lp.compLpL_compLpL {α E F G 𝕜 𝕜' σ τ : Type*}
    [NormedAddCommGroup E] [NormedAddCommGroup F] [NormedAddCommGroup G]
    [NormedField 𝕜] [NormedField 𝕜'] [NormedField σ] [NormedField τ]
    [NormedSpace 𝕜 E] [NormedSpace 𝕜' F] [NormedSpace σ G] [NormedSpace τ G]
    {p : ℝ≥0∞} {μ : Measure α}
    [RingHomIsometric σ] [RingHomIsometric τ]
    (L₁ : E →SL[σ] F) (L₂ : F →SL[τ] G) :
    (L₂.compLpL (μ := μ) (p := p)).comp (L₁.compLpL (μ := μ) (p := p)) =
      (L₂.comp L₁).compLpL (μ := μ) (p := p) := by
  sorry
