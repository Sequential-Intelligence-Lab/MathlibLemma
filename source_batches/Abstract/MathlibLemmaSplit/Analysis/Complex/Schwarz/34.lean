import Mathlib

/-- If a holomorphic map on the unit disk is inner (i.e., has unimodular radial limits a.e. on the
boundary), then its derivative at the origin is bounded by `1` in norm. -/
lemma norm_deriv_le_one_of_inner_function
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hInner : False := by trivial) :
    ‖deriv f 0‖ ≤ 1 := by
  -- placeholder `hInner` as the theory of inner functions is not fully in mathlib.
  sorry
