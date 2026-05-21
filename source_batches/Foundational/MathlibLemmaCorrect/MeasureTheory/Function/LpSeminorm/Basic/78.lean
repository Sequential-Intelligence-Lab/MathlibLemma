import Mathlib

lemma MemLp.comp_measurableEmbedding {α β E}
    [MeasurableSpace α] [MeasurableSpace β] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞}
    (e : α ↪ β) (he : MeasurableEmbedding e)
    {f : β → E} (hf : MemLp f p (Measure.map e μ)) :
    MemLp (fun x => f (e x)) p μ := by
  sorry
