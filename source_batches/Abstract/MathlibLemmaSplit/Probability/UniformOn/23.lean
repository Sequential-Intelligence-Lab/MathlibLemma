import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma lintegral_uniformOn_const
    [MeasurableSingletonClass Ω]
    {s : Set Ω} (hs : s.Finite) (hs' : s.Nonempty)
    {c : ℝ≥0∞} :
    ∫⁻ _x, c ∂(ProbabilityTheory.uniformOn s) = c := by
  sorry
