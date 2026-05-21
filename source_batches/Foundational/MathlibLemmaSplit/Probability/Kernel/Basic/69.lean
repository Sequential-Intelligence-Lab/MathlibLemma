import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.boolKernel_comapRight {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {μ ν : Measure β} {f : α → β} (hf : MeasurableEmbedding f) :
    Kernel.comapRight (Kernel.boolKernel μ ν) hf =
      Kernel.boolKernel (Measure.comap f μ) (Measure.comap f ν) := by
  sorry
