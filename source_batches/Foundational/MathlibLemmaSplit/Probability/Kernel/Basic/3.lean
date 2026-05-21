import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.deterministic_lintegral_indicator {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSingletonClass β]
    {f : β → ℝ≥0∞} {g : α → β} (hg : Measurable g)
    {s : Set β} (hs : MeasurableSet s) (a : α) :
    ∫⁻ x, s.indicator f x ∂Kernel.deterministic g hg a =
      (s.indicator f) (g a) := by
  sorry
