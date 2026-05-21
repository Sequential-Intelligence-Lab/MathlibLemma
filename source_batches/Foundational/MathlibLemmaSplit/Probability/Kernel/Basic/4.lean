import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.deterministic_map_preimage {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {f : α → β} (hf : Measurable f) {h : β → γ} (hh : Measurable h) :
    Kernel.map (Kernel.deterministic f hf) h hh =
      Kernel.deterministic (h ∘ f) (hh.comp hf) := by
  sorry
