import Mathlib

lemma groupHomology.groupHomologyIsoTor_succ_exact
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) (n : ℕ) :
    Exact
      (groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A (n+1)).hom
      (groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A n).hom := by
  sorry
