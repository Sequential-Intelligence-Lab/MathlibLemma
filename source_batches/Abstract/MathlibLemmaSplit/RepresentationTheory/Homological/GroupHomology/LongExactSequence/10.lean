import Mathlib

lemma inhomogeneousChains_preserves_directSum
    {k G : Type _} [CommRing k] [Group G]
    (ι : Type _) (M : ι → Rep k G) :
    Nonempty
      (inhomogeneousChains
        (⨁ i, M i) ≅
       HomologicalComplex.directSum (fun i => inhomogeneousChains (M i))) := by
  sorry
