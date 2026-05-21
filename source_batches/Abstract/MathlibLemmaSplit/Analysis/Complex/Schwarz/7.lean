import Mathlib

/-- A variant of the Schwarz lemma on an annulus for maps fixing the inner boundary. -/
lemma norm_deriv_le_on_annulus
    {f : ℂ → ℂ} {c : ℂ} {r R : ℝ}
    (hr : 0 < r) (hR : r < R)
    (hDiff : DifferentiableOn ℂ f (Metric.annulus c r R))
    (h_maps : Set.MapsTo f (Metric.annulus c r R) (Metric.annulus c r R))
    (hfix : ∀ z ∈ Metric.sphere c r, f z = z) :
    ∀ z ∈ Metric.annulus c r R, ‖deriv f z‖ ≤ 1 := by
  sorry
