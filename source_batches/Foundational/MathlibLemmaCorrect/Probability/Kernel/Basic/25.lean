import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.discard_comp_left {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : Kernel Unit β) :
    Kernel.comp (Kernel.discard α) κ =
      Kernel.const α (κ ()) := by
  sorry
