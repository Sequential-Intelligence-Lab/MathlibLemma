import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.ofFunOfCountable_lintegral {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    [Countable α] [MeasurableSingletonClass α]
    (f : α → Measure β) (g : β → ℝ≥0∞)
    (hg : Measurable g) (a : α) :
    ∫⁻ x, g x ∂Kernel.ofFunOfCountable f a =
      ∫⁻ x, g x ∂f a := by
  sorry
