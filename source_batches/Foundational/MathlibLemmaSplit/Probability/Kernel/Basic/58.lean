import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.piecewise_comp_left {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {s : Set α} (hs : MeasurableSet s)
    (κ₁ κ₂ : Kernel α β) (η : Kernel β γ) :
    Kernel.comp (Kernel.piecewise hs κ₁ κ₂) η =
      Kernel.piecewise hs (Kernel.comp κ₁ η) (Kernel.comp κ₂ η) := by
  sorry
