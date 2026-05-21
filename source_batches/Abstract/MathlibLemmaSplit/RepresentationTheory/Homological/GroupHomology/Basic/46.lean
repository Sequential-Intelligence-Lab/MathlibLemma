import Mathlib

lemma groupHomology.groupHomologyIso_of_homotopyEquiv
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    {C D : ChainComplex (ModuleCat k) ℕ}
    (hC : C ≃ᴴ D)
    (eC : C ≅ groupHomology.inhomogeneousChains (k:=k) (G:=G) A) :
    groupHomology.groupHomology (k:=k) (G:=G) A ≅
      D.homologyFunctor.obj := by
  sorry
