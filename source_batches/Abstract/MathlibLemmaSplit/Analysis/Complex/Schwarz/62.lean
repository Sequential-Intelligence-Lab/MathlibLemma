import Mathlib

/-- A holomorphic function with derivative having nonnegative real part on the unit disk is
univalent (injective) if and only if the real part is strictly positive. -/
lemma injOn_iff_deriv_re_pos_or_zero
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hReNonneg : ∀ z ∈ Metric.ball 0 1, 0 ≤ (deriv f z).re) :
    (Set.InjOn f (Metric.ball 0 1) ↔ ∀ z ∈ Metric.ball 0 1, 0 < (deriv f z).re) := by
  sorry
