import Mathlib

lemma groupHomology.map_trivialTensor_right
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    groupHomology (A ⊗ (Rep.trivial G k)) n ≅
      groupHomology A n := by
  sorry
