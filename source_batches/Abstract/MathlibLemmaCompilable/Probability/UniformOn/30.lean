import Mathlib

variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory Filter Topology

lemma weakConvergence_uniformOn_finset
    [TopologicalSpace Ω] [MeasurableSingletonClass Ω]
    (μ : ℕ → Measure Ω)
    [∀ n, IsProbabilityMeasure (μ n)]
    (s : ℕ → Set Ω)
    (hs : ∀ n, (s n).Finite ∧ (s n).Nonempty)
    (hlim : (fun n => ProbabilityTheory.uniformOn (s n)) ⟶ μ) :
    True := by
  -- placeholder lemma to represent weak convergence; structure is nontrivial
  sorry