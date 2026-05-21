import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_preimage_injective
    [MeasurableSingletonClass Ω] [MeasurableSingletonClass Ω']
    {f : Ω' → Ω} (hf : Measurable f) (hinj : Function.Injective f) (s : Set Ω) :
    ProbabilityTheory.uniformOn (f ⁻¹' s) =
      (ProbabilityTheory.uniformOn s).map f := by
  sorry
