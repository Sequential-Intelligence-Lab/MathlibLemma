import Mathlib

lemma MemLp.comp_equiv_measurePreserving {α β E}
    [MeasurableSpace α] [MeasurableSpace β] [ContinuousENorm E]
    {μ : Measure α} {ν : Measure β} {p : ℝ≥0∞}
    (e : α ≃ᵐ β) {f : β → E} (hf : MemLp f p ν)
    (hμ : Measure.map e μ = ν) :
    MemLp (fun x => f (e x)) p μ := by
  sorry
