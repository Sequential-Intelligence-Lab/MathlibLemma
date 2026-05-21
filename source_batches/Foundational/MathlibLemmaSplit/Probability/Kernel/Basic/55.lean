import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.piecewise_symm {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {s : Set α} (hs : MeasurableSet s)
    (κ η : Kernel α β) :
    Kernel.piecewise hs κ η =
      Kernel.piecewise hsᶜ η κ := by
  sorry
