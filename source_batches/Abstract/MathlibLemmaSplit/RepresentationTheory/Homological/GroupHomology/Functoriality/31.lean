import Mathlib

lemma groupHomology.map_trivialTensor_left
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    groupHomology ((Rep.trivial G k) ⊗ A) n ≅
      groupHomology A n := by
  sorry
