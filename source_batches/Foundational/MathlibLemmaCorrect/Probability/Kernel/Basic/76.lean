import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.ofFunOfCountable_comapRight {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    [Countable α] [MeasurableSingletonClass α]
    (f : α → Measure β) {g : γ → β} (hg : MeasurableEmbedding g) :
    Kernel.comapRight (Kernel.ofFunOfCountable f) hg =
      Kernel.ofFunOfCountable (fun a => Measure.comap g (f a)) := by
  sorry
