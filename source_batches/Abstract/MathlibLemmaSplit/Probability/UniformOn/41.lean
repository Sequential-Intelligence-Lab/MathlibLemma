import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_image_involutive
    [MeasurableSingletonClass Ω]
    {f : Ω → Ω} (hf : f ∘ f = id)
    (hf_meas : Measurable f)
    {s : Set Ω} :
    ProbabilityTheory.uniformOn (f '' s) =
      (ProbabilityTheory.uniformOn s).map f := by
  sorry

/-! ### 8. Connection to empirical measures -/

variable {X : Type*} [MeasurableSpace X]
