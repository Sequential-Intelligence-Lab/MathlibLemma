import Mathlib

lemma groupHomology.groupHomologyIso_of_quasiIso_chains
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (C : ChainComplex (ModuleCat k) ℕ)
    (f : groupHomology.inhomogeneousChains (k:=k) (G:=G) A ⟶ C)
    (hf : QuasiIso f) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅ C.homology n := by
  sorry
