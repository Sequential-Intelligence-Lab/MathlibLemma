import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.piecewise_empty {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ η : Kernel α β) :
    Kernel.piecewise (MeasurableSet.empty : MeasurableSet (s := (∅ : Set α))) κ η = η := by
  sorry
