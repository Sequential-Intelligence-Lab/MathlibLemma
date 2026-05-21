import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.deterministic_comp_eq {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {f : α → β} {g : β → γ} (hf : Measurable f) (hg : Measurable g) :
    Kernel.deterministic (g ∘ f) (hg.comp hf) =
      Kernel.comp (Kernel.deterministic f hf) (Kernel.deterministic g hg) := by
  sorry
