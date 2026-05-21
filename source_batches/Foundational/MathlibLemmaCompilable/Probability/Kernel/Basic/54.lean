import Mathlib

open MeasureTheory ProbabilityTheory

namespace ProbabilityTheory

noncomputable def kernelDeterministicComp
    {α β γ : Type*}
    [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    (f : α → β) (g : β → γ)
    (hf : Measurable f) (hg : Measurable g) :
    Kernel α γ :=
  Kernel.deterministic (g ∘ f) (hg.comp hf)

lemma kernel_piecewise_empty
    {α β : Type*}
    [MeasurableSpace α] [MeasurableSpace β]
    (κ η : Kernel α β) :
    Kernel.piecewise
      (s := (∅ : Set α))
      (by
        simpa using (MeasurableSet.empty : MeasurableSet (∅ : Set α)))
      κ η = η := by
  sorry

end ProbabilityTheory