import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma integral_uniformOn_eq_average
    [MeasurableSingletonClass Ω]
    {s : Set Ω} (hs : s.Finite) (hs' : s.Nonempty)
    {β} [NormedAddCommGroup β] [NormedSpace ℝ β]
    [CompleteSpace β]
    {f : Ω → β} (hf : Measurable f) :
    ∫ x, f x ∂(ProbabilityTheory.uniformOn s) =
      (∑ x in hs.toFinset, f x) / (Nat.card s : ℝ) := by
  sorry
