import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.id_lintegral_indicator {α : Type*}
    [MeasurableSpace α]
    {f : α → ℝ≥0∞} (hf : Measurable f)
    {s : Set α} (hs : MeasurableSet s) (a : α) :
    ∫⁻ x, s.indicator f x ∂(Kernel.id a) = s.indicator f a := by
  sorry
