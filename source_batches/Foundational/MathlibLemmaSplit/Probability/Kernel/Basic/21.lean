import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.copy_restrict_left {α : Type*}
    [MeasurableSpace α] {s : Set α} (hs : MeasurableSet s) :
    (Kernel.copy α).restrict (hs.preimage measurable_fst) =
      Kernel.copy α := by
  sorry
