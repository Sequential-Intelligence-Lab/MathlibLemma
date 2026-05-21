import Mathlib

lemma groupHomology.inhomogeneousChainsIso_naturality
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    {A A' : Rep k G} (f : A ⟶ A') :
    (groupHomology.inhomogeneousChainsIso (k:=k) (G:=G) A).hom ≫
      ((barComplex k G).coinvariantsTensorObj A).map
        ((barComplex k G).map f) =
    (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).map
      (ModuleCat.ofHom (LinearMap.comp _ _)) ≫
      (groupHomology.inhomogeneousChainsIso (k:=k) (G:=G) A').hom := by
  sorry
