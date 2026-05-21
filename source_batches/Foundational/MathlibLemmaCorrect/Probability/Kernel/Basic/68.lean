import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.boolKernel_restrict {α : Type*}
    [MeasurableSpace α] {μ ν : Measure α}
    {s : Set α} (hs : MeasurableSet s) :
    (Kernel.boolKernel μ ν).restrict hs =
      Kernel.boolKernel (μ.restrict s) (ν.restrict s) := by
  sorry
