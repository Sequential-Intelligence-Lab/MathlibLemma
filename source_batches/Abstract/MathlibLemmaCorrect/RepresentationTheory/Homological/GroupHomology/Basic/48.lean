import Mathlib

lemma groupHomology.groupHomologyIsoTor_comp_torIso
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) (n : ℕ)
    (P : ProjectiveResolution (Rep.trivial k G k)) :
    groupHomology.groupHomologyIso (k:=k) (G:=G) A n P =
      groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A n ≪≫
        Rep.torIso (k:=k) (G:=G) A P n := by
  sorry
