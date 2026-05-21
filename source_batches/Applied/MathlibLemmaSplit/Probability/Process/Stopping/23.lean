import Mathlib

-- 24. If a stopping time is almost surely finite, stopped value is defined μ-a.e.
lemma ae_finite_stoppingTime_untopA
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Preorder ι]
  (τ : Ω → WithTop ι)
  (h : ∀ᵐ ω ∂μ, τ ω ≠ ⊤) :
  ∀ᵐ ω ∂μ, ∃ t : ι, τ ω = t := by
  sorry
