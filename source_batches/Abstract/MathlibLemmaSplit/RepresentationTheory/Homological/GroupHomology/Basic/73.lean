import Mathlib

lemma groupHomology.toCycles_surjective
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (i j : ℕ) :
    Function.Surjective (groupHomology.toCycles (k:=k) (G:=G) A i j) := by
  sorry
