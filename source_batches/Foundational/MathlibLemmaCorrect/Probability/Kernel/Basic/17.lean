import Mathlib


noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)
lemma Kernel.copy_marginal_fst {α : Type*}
    [MeasurableSpace α] (a : α) :
    (Measure.map Prod.fst (Kernel.copy α a)) = Measure.dirac a := by
  sorry
