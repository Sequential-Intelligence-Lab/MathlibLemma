import Mathlib

lemma Lp.eLpNorm_smul (α 𝕜 E : Type*) {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α} [NormedRing 𝕜] [NormedAddCommGroup E] [Module 𝕜 E]
    [MeasureTheory.IsBoundedSMul 𝕜 E] (c : 𝕜) (f : MeasureTheory.Lp E p μ) :
    MeasureTheory.eLpNorm (c • f) p μ ≤ ‖c‖ₑ * MeasureTheory.eLpNorm f p μ := by
  sorry
