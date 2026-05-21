import Mathlib

/-- If a family of compact metric spaces has uniformly bounded diameter
and is totally bounded in Gromov-Hausdorff distance, then its union of underlying
metric spaces embeds in a compact metric space. -/
lemma GromovHausdorff.exists_common_compact_ambient
    (ι : Type*) (X : ι → Type*)
    [∀ i, MetricSpace (X i)]
    [∀ i, CompactSpace (X i)]
    [∀ i, Nonempty (X i)]
    (C : ℝ)
    (hdiam : ∀ i, diam (Set.univ : Set (X i)) ≤ C)
    (htb : TotallyBounded (Set.range (fun i => GromovHausdorff.toGHSpace (X i)))) :
    ∃ (Z : Type*) [MetricSpace Z] [CompactSpace Z],
      ∀ i, ∃ (Φ : X i → Z), Isometry Φ := by
  sorry
