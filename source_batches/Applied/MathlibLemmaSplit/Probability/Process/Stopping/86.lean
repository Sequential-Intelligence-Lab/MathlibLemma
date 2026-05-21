import Mathlib

-- 87. If τ is bounded a.s., then its σ-algebra is σ-finite w.r.t. μ.
lemma IsStoppingTime.sigmaFinite_of_bounded
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Preorder ι]
  (f : Filtration ι m) (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (hbd : ∃ N : ι, ∀ᵐ ω ∂μ, τ ω ≤ N) :
  SigmaFinite (μ.trim hτ.measurableSpace_le) := by
  sorry
