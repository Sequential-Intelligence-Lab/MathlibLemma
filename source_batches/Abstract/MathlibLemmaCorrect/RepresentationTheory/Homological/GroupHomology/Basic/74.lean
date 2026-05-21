import Mathlib

lemma groupHomology.groupHomologyπ_naturality
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    (groupHomology.iCycles (k:=k) (G:=G) A n) ≫
      (groupHomology.groupHomology.π (k:=k) (G:=G) A n) =
    (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).homologyπ n := by
  sorry
