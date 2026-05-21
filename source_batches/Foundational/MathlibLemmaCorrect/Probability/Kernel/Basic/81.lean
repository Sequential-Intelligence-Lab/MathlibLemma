import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.restrict_lintegral_indicator {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : Kernel α β) {s : Set β} (hs : MeasurableSet s)
    (a : α) (f : β → ℝ≥0∞) :
    ∫⁻ x, s.indicator f x ∂κ.restrict hs a =
      ∫⁻ x in s, f x ∂κ a := by
  sorry
