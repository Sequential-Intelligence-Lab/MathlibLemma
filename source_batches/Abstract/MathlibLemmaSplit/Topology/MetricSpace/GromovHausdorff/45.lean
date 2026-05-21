import Mathlib

/-- A quantitative version of the Gromov compactness theorem specialized to balls
in a fixed separable metric space. -/
lemma GromovHausdorff.compact_family_of_balls
    {X : Type*} [MetricSpace X] [ProperSpace X] [Nonempty X]
    (R : ℝ) (hR : 0 < R) :
    IsCompact
      (Set.range (fun x : X =>
        GromovHausdorff.toGHSpace
          (Subtype fun y : X => dist x y ≤ R))) := by
  sorry
