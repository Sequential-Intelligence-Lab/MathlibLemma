import Mathlib

lemma groupHomology.groupHomologyIsoTor_congr
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    {A B : Rep k G} (e : A ≅ B) (n : ℕ) :
    groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A n ≪≫
      (((Rep.Tor k G n).map e.hom).app (Rep.trivial k G k)) =
    groupHomology.groupHomologyIsoTor (k:=k) (G:=G) B n := by
  sorry
