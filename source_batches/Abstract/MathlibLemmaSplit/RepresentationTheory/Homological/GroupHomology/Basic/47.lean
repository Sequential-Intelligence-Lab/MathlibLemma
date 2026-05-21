import Mathlib

lemma groupHomology.groupHomologyIsoTor_of_bar_resolution
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A n =
      groupHomology.groupHomologyIso (k:=k) (G:=G) A n (barResolution k G) := by
  sorry
