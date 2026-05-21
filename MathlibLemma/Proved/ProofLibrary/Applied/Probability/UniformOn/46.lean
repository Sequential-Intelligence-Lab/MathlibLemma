import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory

lemma uniformOn_restrict_univ
    [MeasurableSingletonClass Ω]
    {s : Set Ω} :
    (ProbabilityTheory.uniformOn s).restrict Set.univ =
      ProbabilityTheory.uniformOn s := by
  -- Coerce `uniformOn s` to a measure and apply the general lemma `restrict_univ`.
  simpa using
    (Measure.restrict_univ (μ := (ProbabilityTheory.uniformOn s : Measure Ω)))
