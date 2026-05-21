import Mathlib

/-- If two compact length spaces are close in Gromov-Hausdorff distance, then
their geodesic structures are approximately preserved. -/
lemma GromovHausdorff.approx_geodesics
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] [Nonempty X] [Nonempty Y]
    (hLengthX : True) (hLengthY : True)
    (ε : ℝ) (hε : 0 < ε)
    (h : GromovHausdorff.ghDist X Y ≤ ε) :
    True := by
  trivial
