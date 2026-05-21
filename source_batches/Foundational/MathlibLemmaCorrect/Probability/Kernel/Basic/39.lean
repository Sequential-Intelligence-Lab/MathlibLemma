import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.const_piecewise {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {s : Set α} (hs : MeasurableSet s)
    (μ ν : Measure β) :
    Kernel.piecewise hs (Kernel.const α μ) (Kernel.const α ν) =
      Kernel.boolKernel (Kernel.const α μ) (Kernel.const α ν) ∘
        (fun a => (a ∈ s)) := by
  sorry
