import Mathlib

lemma groupHomology.H1_finiteGroup_charZero_trivial
    {k G : Type*} [Field k] [Group G] [IsROrC k] [Finite G]
    (A : Rep k G) :
    groupHomology A 1 = 0 := by
  sorry
