import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.const_eq_of_forall_eq {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {κ : Kernel α β} {μ : Measure β}
    (hκ : ∀ a, κ a = μ) :
    κ = Kernel.const α μ := by
  sorry
