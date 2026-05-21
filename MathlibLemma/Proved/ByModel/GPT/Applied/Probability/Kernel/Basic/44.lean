import Mathlib

open ProbabilityTheory

noncomputable def Kernel.deterministicComp {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)

lemma Kernel.restrict_empty {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ : Kernel α β) :
    κ.restrict (MeasurableSet.empty : MeasurableSet (∅ : Set β)) = 0 := by
  classical
  -- Use extensionality: compare values on all measurable sets
  ext a s hs
  -- On the left we get the measure (κ a) restricted to ∅, on the right the zero measure.
  -- Both evaluate to 0 on any measurable set.
  simp [Kernel.restrict, hs]