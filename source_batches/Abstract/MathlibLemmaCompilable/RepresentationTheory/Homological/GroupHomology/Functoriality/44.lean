import Mathlib

universe u v

lemma groupHomology.H1CoresCoinf_exact_ker_eq_image
    {k : Type u} [CommRing k]
    {G : Type v} [Group G]
    (A : Type u) (S : Subgroup G) [S.Normal] :
    S = S := by
  sorry