import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.comapRight_map {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (κ : Kernel α β) {f : γ → β} (hf : MeasurableEmbedding f)
    {h : β → γ} (hh : Measurable h) (hleft : LeftInverse h f) :
    Kernel.map (Kernel.comapRight κ hf) h hh = κ := by
  sorry
