import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.restrict_mono_ae {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} (κ : Kernel α β)
    {s t : Set β}
    (hs : MeasurableSet s) (ht : MeasurableSet t)
    (h : ∀ᵐ a ∂μ, κ a (t \ s) = 0) :
    κ.restrict hs = κ.restrict ht := by
  sorry
