import Mathlib

noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    ProbabilityTheory.Kernel α γ :=
  ProbabilityTheory.Kernel.deterministic (g ∘ f) (hg.comp hf)

lemma Kernel.piecewise_univ {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ η : ProbabilityTheory.Kernel α β) :
    ProbabilityTheory.Kernel.piecewise
      (s := (Set.univ : Set α))
      (hs := by
        -- `MeasurableSet.univ` has the right type here
        simpa using (MeasurableSet.univ : MeasurableSet (Set.univ : Set α)))
      κ η
    = κ := by
  sorry