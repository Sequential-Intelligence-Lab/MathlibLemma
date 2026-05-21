import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.piecewise_comp_right {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {s : Set α} (hs : MeasurableSet s)
    (κ : Kernel α β) (η₁ η₂ : Kernel β γ) :
    Kernel.comp κ (Kernel.piecewise hs η₁ η₂) =
      Kernel.piecewise hs (Kernel.comp κ η₁) (Kernel.comp κ η₂) := by
  sorry
