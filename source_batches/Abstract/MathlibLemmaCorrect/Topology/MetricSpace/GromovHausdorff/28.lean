import Mathlib

/-- The Kuratowski embedding realizes the infimum in the definition of the Gromov-Hausdorff
distance between a compact metric space and its image in `ℓ^∞(ℝ)`. -/
lemma GromovHausdorff.ghDist_eq_hausdorffDist_kuratowski
    (X : Type*) [MetricSpace X] [CompactSpace X] [Nonempty X] :
    ∃ (Y : Type*) [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
       (Φ : X → Y), Isometry Φ ∧
       GromovHausdorff.ghDist X Y =
         hausdorffDist (Set.range (kuratowskiEmbedding X)) (Set.range Φ) := by
  sorry
