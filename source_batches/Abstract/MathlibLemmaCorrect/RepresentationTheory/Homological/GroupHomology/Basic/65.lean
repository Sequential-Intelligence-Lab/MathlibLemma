import Mathlib

lemma groupHomology.groupHomologyIsoTensorTrivial
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (A ⊗ Rep.trivial k G k) n ≅
      groupHomology.groupHomology (k:=k) (G:=G) A n := by
  sorry
