import Mathlib

lemma groupHomology.H1CoresCoinf_isShortExact
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (S : Subgroup G) [S.Normal] :
    (groupHomology.H1CoresCoinf A S).IsShortExact := by
  sorry
