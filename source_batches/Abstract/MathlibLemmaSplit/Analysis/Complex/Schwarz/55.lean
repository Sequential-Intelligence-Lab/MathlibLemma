import Mathlib

/-- A holomorphic self-map of the unit disk with derivative of modulus exactly one at the origin
and fixing the origin is a disk automorphism preserving the origin. -/
lemma exists_disk_automorphism_of_norm_deriv_eq_one
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hfix : f 0 = 0)
    (hderiv : ‖deriv f 0‖ = 1) :
    ∃ a : ℂ, ‖a‖ < 1 ∧
      Set.EqOn f (fun z => (z + a) / (1 + Complex.conj a * z)) (Metric.ball 0 1) := by
  sorry
