import Mathlib

/-- A family of compact metric spaces with uniformly bounded covering numbers at all scales
and uniformly positive lower bound on diameter is infinite in Gromov-Hausdorff space. -/
lemma GromovHausdorff.infinite_family_of_large_diameter
    (ι : Type*) (X : ι → Type*)
    [∀ i, MetricSpace (X i)] [∀ i, CompactSpace (X i)] [∀ i, Nonempty (X i)]
    (K : ℕ → ℕ)
    (hK : ∀ i n, ∃ s : Set (X i), (#s) ≤ K n ∧
      Set.univ ⊆ ⋃ x ∈ s, Metric.ball x ((n+1)⁻¹))
    (hPos : ∀ i, 0 < diam (Set.univ : Set (X i))) :
    Set.Infinite (Set.range (fun i => GromovHausdorff.toGHSpace (X i))) := by
  sorry
