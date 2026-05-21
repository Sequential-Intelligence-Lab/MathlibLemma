import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma tendsto_uniformOn_finite_subsets
    [MeasurableSingletonClass Ω]
    {μ : Measure Ω} [IsProbabilityMeasure μ]
    {K : Set (Set Ω)} (hdir : DirectedOn (· ⊆ ·) K)
    (hfinite : ∀ s ∈ K, s.Finite ∧ s.Nonempty)
    (hcover : (⋃ s ∈ K, s) = Set.univ)
    (hμ : ∀ s ∈ K, μ s = 1) :
    Filter.Tendsto (fun s : K => ProbabilityTheory.uniformOn s)
      Filter.cofinite (𝓝 μ) := by
  sorry
