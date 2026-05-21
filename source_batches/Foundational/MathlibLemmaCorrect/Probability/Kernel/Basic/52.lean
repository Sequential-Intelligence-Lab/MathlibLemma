import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.piecewise_const_right {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {s : Set α} (hs : MeasurableSet s)
    (κ : Kernel α β) (μ : Measure β) :
    Kernel.piecewise hs κ (Kernel.const α μ) =
      Kernel.piecewise sᶜ (Kernel.const α μ) κ := by
  sorry
