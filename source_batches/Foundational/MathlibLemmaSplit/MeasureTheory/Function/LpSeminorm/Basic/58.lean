import Mathlib

lemma MemLp.comp_tendsto {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ContinuousENorm E] {μ : Measure α} {p : ℝ≥0∞}
    {f : β → E} {g : ℕ → α → β} {h : α → β}
    (hg : ∀ n, AEMeasurable (g n) μ)
    (hf : MemLp f p (Measure.map h μ))
    (ht : Tendsto (fun n x => g n x) atTop (𝓟 (h ⁻¹' Set.univ))) :
    MemLp (fun x => f (h x)) p μ := by
  sorry
