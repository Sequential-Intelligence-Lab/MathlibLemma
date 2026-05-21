import Mathlib

lemma variance_comp_equiv {Ω Ω' : Type*}
    {mΩ : MeasurableSpace Ω} {mΩ' : MeasurableSpace Ω'}
    {μ : Measure Ω} (e : Ω ≃ᵐ Ω') (X : Ω' → ℝ) :
    ProbabilityTheory.variance (fun ω => X (e ω)) μ =
      ProbabilityTheory.variance X (μ.map e) := by
  sorry
