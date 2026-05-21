import Mathlib

/-- Given GH-convergence of compact metric spaces and a uniformly equicontinuous family
of maps into another compact metric space, one gets a subsequential limit in the target. -/
lemma GromovHausdorff.compactness_of_maps
    {X : ℕ → Type*} {Y : Type*}
    [∀ n, MetricSpace (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (f : ∀ n, X n → Y)
    (hEqui : ∀ ε > 0, ∃ δ > 0, ∀ n x y, dist x y < δ → dist (f n x) (f n y) < ε)
    (hBound : ∀ n, Bornology.IsBounded (Set.range (f n)))
    (hGH : ∃ Z : Type*, True) :
    True := by
  -- placeholder extremely nontrivial lemma
  sorry