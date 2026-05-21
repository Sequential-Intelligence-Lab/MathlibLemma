import Mathlib

lemma groupHomology.groupHomology_zero_eq_coinvariants
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) :
    groupHomology.groupHomology (k:=k) (G:=G) A 0 ≅
      (Rep.coinvariantsTensor k G).obj A.obj (Rep.trivial k G k) := by
  sorry
