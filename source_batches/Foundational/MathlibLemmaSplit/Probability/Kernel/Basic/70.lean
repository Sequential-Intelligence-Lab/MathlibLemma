import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.boolKernel_map {α : Type*}
    [MeasurableSpace α]
    {μ ν : Measure α} {f : α → α} (hf : Measurable f) :
    Kernel.map (Kernel.boolKernel μ ν) f hf =
      Kernel.boolKernel (Measure.map f μ) (Measure.map f ν) := by
  sorry
