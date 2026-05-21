import Mathlib

lemma groupHomology.H1CoresCoinf_mono_f
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (S : Subgroup G) [S.Normal] :
    Mono (groupHomology.H1CoresCoinf A S).f := by
  sorry
