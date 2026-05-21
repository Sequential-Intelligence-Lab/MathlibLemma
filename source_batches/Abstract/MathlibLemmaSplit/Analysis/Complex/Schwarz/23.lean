import Mathlib

/-- A self-map of the unit disk that is conformal at a point and has derivative of modulus one
extends to a Möbius automorphism of the unit disk. -/
lemma exists_moebius_of_conformal_at_unitDisk
    {f : ℂ → ℂ} {z₀ : ℂ}
    (hz₀ : z₀ ∈ Metric.ball 0 1)
    (hDiff : DifferentiableAt ℂ f z₀)
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hderiv : ‖deriv f z₀‖ = 1) :
    ∃ φ : ℂ ≃ᵐ MobiusTransform, True := by
  -- NOTE: placeholder type; in mathlib the precise type for Möbius maps is different.
  sorry
