import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.restrict_comp_right {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (κ : Kernel α β) (η : Kernel β γ)
    {s : Set β} (hs : MeasurableSet s) :
    (κ.restrict hs).comp η =
      (κ.comp η).restrict (MeasurableSet.preimage measurable_fst hs) := by
  sorry
