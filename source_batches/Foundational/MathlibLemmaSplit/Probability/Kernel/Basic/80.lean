import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.sum_const_lintegral {α β ι : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    [Countable ι]
    (μ : ι → Measure β) (g : β → ℝ≥0∞)
    (hg : Measurable g) (a : α) :
    ∫⁻ x, g x ∂(Kernel.sum fun n => Kernel.const α (μ n)) a =
      ∑' n, ∫⁻ x, g x ∂μ n := by
  sorry
