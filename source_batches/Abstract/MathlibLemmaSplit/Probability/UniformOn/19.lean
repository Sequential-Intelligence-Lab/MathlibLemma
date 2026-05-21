import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma indep_set_uniformOn_univ
    [MeasurableSingletonClass Ω] [Fintype Ω]
    {s t : Set Ω} :
    ProbabilityTheory.IndepSets (fun _ => s) (fun _ => t)
      (ProbabilityTheory.uniformOn (Set.univ : Set Ω)) := by
  sorry
