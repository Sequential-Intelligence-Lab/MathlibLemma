import Mathlib

lemma groupHomology.groupHomology_tensor_with_scalar
    {k k' G : Type*} [CommRing k] [CommRing k'] [Group G]
    [Algebra k k']
    (A : Rep k G) (n : ℕ) :
    (groupHomology.groupHomology (k:=k) (G:=G) A n) ⊗[k] k' ≅
      groupHomology.groupHomology (k:=k') (G:=G) (A.baseChange k') n := by
  sorry
