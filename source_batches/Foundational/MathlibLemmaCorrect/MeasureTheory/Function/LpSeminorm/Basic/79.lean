import Mathlib

lemma eLpNorm_comp_measurableEmbedding {α β E}
    [MeasurableSpace α] [MeasurableSpace β] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞}
    (e : α ↪ β) (he : MeasurableEmbedding e) {f : β → E} :
    eLpNorm (fun x => f (e x)) p μ = eLpNorm f p (Measure.map e μ) := by
  sorry
