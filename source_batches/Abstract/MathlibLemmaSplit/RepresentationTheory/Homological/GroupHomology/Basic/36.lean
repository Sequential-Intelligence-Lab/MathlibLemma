import Mathlib

lemma groupHomology.groupHomology_of_finite_group
    {k G : Type*} [CommRing k] [Group G] [Fintype G]
    [NoZeroDivisors k]
    (A : Rep k G) (n : ℕ) :
    Module.Free k (groupHomology.groupHomology (k:=k) (G:=G) A n) := by
  sorry
