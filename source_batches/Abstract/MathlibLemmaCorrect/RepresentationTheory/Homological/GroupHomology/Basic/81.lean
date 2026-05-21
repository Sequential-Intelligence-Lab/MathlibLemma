import Mathlib

lemma groupHomology.isZero_groupHomology_all_of_projective_trivial
    {k G : Type*} [CommRing k] [Group G]
    [Projective (Rep.trivial k G k)] (A : Rep k G) (n : ℕ) (hn : n ≥ 1) :
    IsZero (groupHomology.groupHomology (k:=k) (G:=G) A n) := by
  sorry
