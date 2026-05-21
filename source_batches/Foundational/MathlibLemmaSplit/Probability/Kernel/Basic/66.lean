import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.boolKernel_comp_left {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (μ ν : Measure α) (κ : Kernel α β) :
    Kernel.comp (Kernel.boolKernel μ ν) κ =
      Kernel.boolKernel (Measure.bind μ κ) (Measure.bind ν κ) := by
  sorry
