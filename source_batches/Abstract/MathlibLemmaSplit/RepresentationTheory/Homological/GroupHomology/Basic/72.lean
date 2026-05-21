import Mathlib

lemma groupHomology.iCycles_injective
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    Function.Injective (groupHomology.iCycles (k:=k) (G:=G) A n) := by
  sorry
