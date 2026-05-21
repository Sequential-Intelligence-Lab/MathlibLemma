import Mathlib

lemma groupHomology.groupHomology_of_free_rep_vanishes_high
    {k G : Type*} [CommRing k] [Group G] [Fintype G]
    (A : Rep k G) [Projective A]
    (n : ℕ) (hn : 1 < n) :
    IsZero (groupHomology.groupHomology (k:=k) (G:=G) A n) := by
  sorry
