import Mathlib

/-- The Gromov-Hausdorff distance between subspaces induced by isometric embeddings
is controlled by the Hausdorff distance between their images. -/
lemma GromovHausdorff.ghDist_subtype_le_hausdorffDist_image
    {X Y : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace Y]
    (s : Set Y) (t : Set Y)
    (Φ : X → Y) (Ψ : X → Y)
    (hΦ : Isometry Φ) (hΨ : Isometry Ψ)
    (hΦs : Set.range Φ ⊆ s)
    (hΨt : Set.range Ψ ⊆ t) :
    GromovHausdorff.ghDist (Subtype s) (Subtype t) ≤
      hausdorffDist (Set.range Φ) (Set.range Ψ) := by
  sorry
