import Mathlib

lemma groupHomology.groupHomologyIso_of_isomorphic_bar_complexes
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G)
    (e : barComplex k G ≅ barComplex k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      (e.homological_complex.coinvariantsTensorObj A).homology n := by
  sorry
