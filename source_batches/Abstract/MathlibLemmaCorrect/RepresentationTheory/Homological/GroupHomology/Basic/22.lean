import Mathlib

lemma groupHomology.inhomogeneousChainsIso_homology
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) (n : ℕ) :
    (groupHomology.inhomogeneousChainsIso (k:=k) (G:=G) A).homologyIso n =
      groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A n := by
  sorry
