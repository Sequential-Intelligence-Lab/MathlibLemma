import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.piecewise_univ {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ η : Kernel α β) :
    Kernel.piecewise (MeasurableSet.univ : MeasurableSet (s := (Set.univ : Set α))) κ η = κ := by
  sorry
