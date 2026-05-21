import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.deterministic_unique {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {κ : Kernel α β} {f : α → β} (hf : Measurable f)
    (hκ : ∀ a, κ a = Measure.dirac (f a)) :
    κ = Kernel.deterministic f hf := by
  sorry
