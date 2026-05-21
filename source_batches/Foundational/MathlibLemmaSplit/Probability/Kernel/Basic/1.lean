import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.deterministic_congr_ae {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} {f g : α → β}
    (hf : Measurable f) (hg : Measurable g)
    (hfg : f =ᵐ[μ] g) :
    Kernel.deterministic f hf = Kernel.deterministic g hg := by
  sorry
