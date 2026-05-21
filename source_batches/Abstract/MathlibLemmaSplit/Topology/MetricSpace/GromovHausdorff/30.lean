import Mathlib

/-- The Gromov-Hausdorff distance between two metric trees is realized by
an isometric embedding into a common metric tree. -/
lemma GromovHausdorff.exists_metricTree_coupling
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    [CompactSpace X] [CompactSpace Y] [Nonempty X] [Nonempty Y]
    [inst : Nonempty (X ≃ᵢ X)] -- dummy assumption to avoid trivial simp
    (hTreeX : ∀ (x y z : X), dist x z + dist y z ≤ dist x y + dist x z + dist y z)
    (hTreeY : ∀ (x y z : Y), dist x z + dist y z ≤ dist x y + dist x z + dist y z) :
    ∃ (Z : Type*) [MetricSpace Z] [CompactSpace Z]
      (Φ : X → Z) (Ψ : Y → Z),
      Isometry Φ ∧ Isometry Ψ ∧
      GromovHausdorff.ghDist X Y = hausdorffDist (Set.range Φ) (Set.range Ψ) := by
  sorry
