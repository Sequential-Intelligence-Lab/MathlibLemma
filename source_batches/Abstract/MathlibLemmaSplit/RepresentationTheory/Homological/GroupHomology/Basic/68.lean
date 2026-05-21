import Mathlib

lemma groupHomology.groupHomologyIso_of_equiv_ring
    {k k' G : Type*} [CommRing k] [CommRing k'] [Group G]
    (e : k ≃+* k') (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ⊗[k] k' ≅
      groupHomology.groupHomology (k:=k') (G:=G) (A.baseChange k') n := by
  sorry
