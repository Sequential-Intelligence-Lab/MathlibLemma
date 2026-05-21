import Mathlib

lemma MemLp.compMeasurePreserving_fst {α β E}
    [MeasurableSpace α] [MeasurableSpace β] [ContinuousENorm E]
    {μ : Measure α} {ν : Measure β} {p : ℝ≥0∞}
    {f : α × β → E} (hf : MemLp f p (μ.prod ν)) :
    MemLp (fun x => f (x, Classical.choice ⟨(default : β)⟩)) p μ := by
  sorry
