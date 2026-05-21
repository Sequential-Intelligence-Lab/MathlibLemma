import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.piecewise_restrict_left {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {s : Set α} (hs : MeasurableSet s)
    (κ η : Kernel α β) :
    (Kernel.piecewise hs κ η).restrict (hs.preimage measurable_id) =
      κ.restrict (hs.preimage measurable_id) := by
  sorry
