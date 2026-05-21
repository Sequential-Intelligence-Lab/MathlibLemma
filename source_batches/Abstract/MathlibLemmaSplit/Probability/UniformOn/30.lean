import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma weakConvergence_uniformOn_finset
    [TopologicalSpace Ω] [MeasurableSingletonClass Ω]
    {μ : Measure Ω} [IsProbabilityMeasure μ]
    {s : ℕ → Set Ω}
    (hs : ∀ n, (s n).Finite ∧ (s n).Nonempty)
    (hlim : (fun n => (ProbabilityTheory.uniformOn (s n)))
      ⟶ μ) :
    True := by
  -- placeholder lemma to represent weak convergence; structure is nontrivial
  sorry

/-! ### 6. Combinatorial / counting style lemmas -/
