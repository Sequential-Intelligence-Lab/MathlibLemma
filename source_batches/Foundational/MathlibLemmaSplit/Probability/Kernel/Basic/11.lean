import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.id_comp_right {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β] (κ : Kernel α β) :
    Kernel.comp κ Kernel.id = κ := by
  sorry
