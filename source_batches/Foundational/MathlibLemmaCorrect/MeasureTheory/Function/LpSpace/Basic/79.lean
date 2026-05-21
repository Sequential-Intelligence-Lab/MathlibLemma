import Mathlib

lemma Lp.compLpL_isometry {α E F 𝕜 𝕜' σ : Type*}
    [NormedAddCommGroup E] [NormedAddCommGroup F]
    [NormedField 𝕜] [NormedField 𝕜']
    [NormedSpace 𝕜 E] [NormedSpace 𝕜' F]
    [RingHomIsometric σ] {p : ℝ≥0∞} {μ : Measure α}
    [Fact (1 ≤ p)] (L : E →SL[σ] F) :
    ‖L.compLpL (μ := μ) (p := p)‖ = ‖L‖ := by
  sorry
