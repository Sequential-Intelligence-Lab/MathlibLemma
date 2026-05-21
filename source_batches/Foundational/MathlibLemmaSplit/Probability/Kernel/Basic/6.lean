import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.deterministic_comp_left {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {f : α → β} {g : γ → α} (hf : Measurable f) (hg : Measurable g) :
    Kernel.comp (Kernel.deterministic g hg) (Kernel.deterministic f hf) =
      Kernel.deterministic (f ∘ g) (hf.comp hg) := by
  sorry
