import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.copy_fst {α : Type*}
    [MeasurableSpace α] (a : α) :
    (Kernel.copy α a) (Prod.fst ⁻¹' {a}) = 1 := by
  sorry
