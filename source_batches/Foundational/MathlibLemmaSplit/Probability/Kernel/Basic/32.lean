import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.swap_restrict {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    {s : Set (β × α)} (hs : MeasurableSet s) :
    (Kernel.swap α β).restrict hs =
      Kernel.swap α β := by
  sorry
