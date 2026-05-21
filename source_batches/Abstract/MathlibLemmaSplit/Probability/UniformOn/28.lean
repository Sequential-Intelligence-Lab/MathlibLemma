import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma variance_uniformOn_finset
    [MeasurableSingletonClass Ω]
    {ι} [Fintype ι]
    {β} [NormedRing β] [NormedAlgebra ℝ β] [CompleteSpace β]
    (s : Finset ι) (f : ι → β) :
    ProbabilityTheory.variance
      (ProbabilityTheory.uniformOn (Set.univ : Set ι))
      f =
      (∑ x in s, ‖f x‖^2) / (Fintype.card ι : ℝ) -
      ‖(∑ x in s, f x) / (Fintype.card ι : ℝ)‖^2 := by
  sorry

/-! ### 5. Approximation & limits of uniform measures -/
