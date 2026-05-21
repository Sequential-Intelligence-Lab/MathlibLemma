import Mathlib

lemma eLpNorm_comp_tendsto_le {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ContinuousENorm E] {μ : Measure α} {p : ℝ≥0∞}
    {f : β → E} {g : ℕ → α → β} {h : α → β}
    (hg : ∀ n, AEMeasurable (g n) μ)
    (hf : AEStronglyMeasurable f (Measure.map h μ))
    (ht : Tendsto (fun n x => g n x) atTop (𝓟 (h ⁻¹' Set.univ))) :
    eLpNorm (fun x => f (h x)) p μ
      ≤ liminf (fun n => eLpNorm (fun x => f (g n x)) p μ) atTop := by
  sorry
