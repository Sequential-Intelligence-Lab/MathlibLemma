import Mathlib

lemma Lp.edist_smul {α 𝕜 E : Type*} {m : MeasurableSpace α}
    {p : ℝ≥0∞} {μ : Measure α}
    [NormedRing 𝕜] [NormedAddCommGroup E] [Module 𝕜 E]
    (c : 𝕜) (f g : MeasureTheory.Lp E p μ) :
    edist (c • f) (c • g) ≤ ‖c‖ₑ * edist f g := by
  sorry
