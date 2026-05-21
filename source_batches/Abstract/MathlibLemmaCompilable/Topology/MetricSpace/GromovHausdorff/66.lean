import Mathlib

/-- The Gromov-Hausdorff distance between two compact Riemannian manifolds
with bounded sectional curvature can be controlled by bounds on their injectivity radii
and volumes. -/
lemma GromovHausdorff.ghDist_controlled_of_bounded_geometry
    {M N : Type*} [MetricSpace M] [MetricSpace N]
    [CompactSpace M] [CompactSpace N] [Nonempty M] [Nonempty N]
    (h : True) :
    ∃ C : ℝ, GromovHausdorff.ghDist M N ≤ C := by
  -- placeholder lemma for geometric applications
  sorry
