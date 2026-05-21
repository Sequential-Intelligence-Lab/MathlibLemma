import Mathlib

lemma groupHomology.groupHomology_isoTor_naturality
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    {A A' : Rep k G} (f : A ⟶ A') (n : ℕ) :
    (groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A n).hom ≫
      (((Rep.Tor k G n).map f).app (Rep.trivial k G k)) =
    (groupHomology.map (k:=k) (G:=G) f n) ≫
      (groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A' n).hom := by
  sorry
