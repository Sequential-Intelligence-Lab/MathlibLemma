import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.id_restrict_eq {α : Type*}
    [MeasurableSpace α] {s : Set α} (hs : MeasurableSet s) :
    (Kernel.id.restrict hs : Kernel α α) =
      Kernel.deterministic id measurable_id := by
  sorry
