import Mathlib

lemma groupHomology.groupHomologyIsoTor_zero
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) :
    groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A 0 =
      (Rep.torIso (k:=k) (G:=G) A (barResolution k G) 0).symm := by
  sorry
