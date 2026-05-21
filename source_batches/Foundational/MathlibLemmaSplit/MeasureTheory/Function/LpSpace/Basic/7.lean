import Mathlib

lemma Lp.smul_mem {α 𝕜 E : Type*} {m : MeasurableSpace α} {p : ℝ≥0∞}
    {μ : Measure α} [NormedRing 𝕜] [NormedAddCommGroup E] [Module 𝕜 E]
    [MeasureTheory.IsBoundedSMul 𝕜 E] (c : 𝕜) (f : MeasureTheory.Lp E p μ) :
    c • (f : α →ₘ[μ] E) ∈ MeasureTheory.Lp E p μ := by
  sorry
