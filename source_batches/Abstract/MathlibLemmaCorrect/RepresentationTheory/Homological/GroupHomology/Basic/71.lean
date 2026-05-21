import Mathlib

lemma groupHomology.cyclesMk_injective
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    (m n : ℕ) (h : (ComplexShape.down ℕ).next m = n) :
    Function.Injective
      (groupHomology.cyclesMk (k:=k) (G:=G) A m n h) := by
  sorry
