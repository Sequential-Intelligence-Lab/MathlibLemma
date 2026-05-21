import Mathlib

lemma groupHomology.groupHomology_isoHomology_coinvariantsTensorBar
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      ((barComplex k G).coinvariantsTensorObj A).homology n := by
  sorry
