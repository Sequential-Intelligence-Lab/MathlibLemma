import Mathlib

-- 13. Compatibility with abelianization in degree 1

lemma groupHomology.H1Iso_abTensor
    {k G : Type*} [CommRing k] [Group G] [IsROrC k]
    (A : Rep k G) :
    groupHomology A 1 ≅
      (ModuleCat.of k (Group.ab G ⊗[ℤ] (ModuleCat.toModule _ A.V))) := by
  sorry
