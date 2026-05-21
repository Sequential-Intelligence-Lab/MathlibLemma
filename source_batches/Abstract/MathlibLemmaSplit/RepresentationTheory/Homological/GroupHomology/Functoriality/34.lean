import Mathlib

lemma groupHomology.functor_preservesDirectSum
    {k G ι : Type*} [CommRing k] [Group G]
    (n : ℕ) (A : ι → Rep k G) :
    (groupHomology.functor k G n).obj (⨁ i, A i) ≅
      ⨁ i, (groupHomology.functor k G n).obj (A i) := by
  sorry
