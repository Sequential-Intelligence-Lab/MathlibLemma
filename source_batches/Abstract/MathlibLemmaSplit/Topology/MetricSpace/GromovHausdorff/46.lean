import Mathlib

/-- If a family of metric spaces has uniformly bounded doubling constant and diameter,
then it is precompact in the Gromov-Hausdorff topology. -/
lemma GromovHausdorff.precompact_of_bounded_doubling
    (ι : Type*) (X : ι → Type*)
    [∀ i, MetricSpace (X i)] [∀ i, CompactSpace (X i)] [∀ i, Nonempty (X i)]
    (C D : ℝ)
    (hdiam : ∀ i, diam (Set.univ : Set (X i)) ≤ C)
    (hdoubling : ∀ (i : ι) (r > 0) (x : X i),
      ∃ s : Finset (X i),
        (∀ y, dist x y ≤ r → ∃ z ∈ s, dist y z ≤ r / 2) ∧
        (s.card : ℝ) ≤ D) :
    TotallyBounded (Set.range (fun i => GromovHausdorff.toGHSpace (X i))) := by
  sorry
