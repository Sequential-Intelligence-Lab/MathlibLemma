import Mathlib

lemma eLpNorm_comp_equiv_measurePreserving {α β E}
    [MeasurableSpace α] [MeasurableSpace β] [ContinuousENorm E]
    {μ : Measure α} {ν : Measure β} {p : ℝ≥0∞}
    (e : α ≃ᵐ β) {f : β → E} (hμ : Measure.map e μ = ν) :
    eLpNorm (fun x => f (e x)) p μ = eLpNorm f p ν := by
  sorry
