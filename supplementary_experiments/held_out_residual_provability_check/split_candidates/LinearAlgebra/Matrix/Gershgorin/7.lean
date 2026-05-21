import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma closedBall_eq_interiorsUnion_spheres
    {E : Type*} [NormedAddCommGroup E] [NormedSpace K E] [ProperSpace E]
    (x : E) (r : ℝ) (hr : 0 ≤ r) :
    Metric.closedBall x r =
      ⋂ (s : ℝ) (hs : s > r), (Metric.closedBall x s) := by
  sorry
