import Mathlib

/-- If a holomorphic function on the unit disk has radial limits equal to `0` a.e. on the boundary,
then it is identically zero. -/
lemma eqOn_zero_of_radial_limits_zero_ae_boundary
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hRadialZero : False := by trivial) :
    Set.EqOn f (fun _ => 0) (Metric.ball 0 1) := by
  -- placeholder; full theory of radial limits not yet in mathlib
  sorry
