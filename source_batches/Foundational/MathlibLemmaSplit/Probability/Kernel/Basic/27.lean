import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.swap_involutive (α β : Type*)
    [MeasurableSpace α] [MeasurableSpace β] :
    Kernel.comp (Kernel.swap α β) (Kernel.swap β α) = Kernel.id := by
  sorry
