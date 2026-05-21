import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma martingale_uniformOn_indicator
    [MeasurableSingletonClass Ω₀]
    {s : ℕ → Set Ω₀}
    (hs : ∀ n, (s n).Finite ∧ (s n).Nonempty)
    (hmono : ∀ n, s n ⊆ s (n+1))
    (F : ℕ → MeasurableSpace Ω₀)
    (hF : ∀ n, F n ≤ F (n+1))
    (hFsup : supᵢ F = ‹MeasurableSpace Ω₀›) :
    ProbabilityTheory.Martingale
      (fun n => ProbabilityTheory.uniformOn (s n))
      F := by
  sorry

/-! ### 10. Miscellaneous structural lemmas -/
