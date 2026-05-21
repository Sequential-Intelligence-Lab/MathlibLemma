import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma lintegral_uniformOn_indicator
    [MeasurableSingletonClass Ω]
    {s t : Set Ω} (hs : s.Finite) (hs' : s.Nonempty) :
    ∫⁻ x, (Set.indicator t (fun _ => (1 : ℝ≥0∞)) x)
      ∂(ProbabilityTheory.uniformOn s)
      = ProbabilityTheory.uniformOn s t := by
  sorry
