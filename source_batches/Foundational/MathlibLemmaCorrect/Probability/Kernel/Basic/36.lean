import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.const_lintegral_eq {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure β} {f : β → ℝ≥0∞} (a b : α) :
    ∫⁻ x, f x ∂Kernel.const α μ a =
      ∫⁻ x, f x ∂Kernel.const α μ b := by
  sorry
