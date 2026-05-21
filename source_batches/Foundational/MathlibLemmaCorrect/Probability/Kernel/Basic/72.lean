import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.boolKernel_id {α : Type*}
    [MeasurableSpace α] (μ : Measure α) :
    Kernel.boolKernel μ μ = Kernel.const Bool μ := by
  sorry
