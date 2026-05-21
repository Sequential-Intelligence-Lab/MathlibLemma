import Mathlib

-- 10. Compatibility of `H1CoresCoinf` with morphisms of representations

lemma groupHomology.H1CoresCoinf_naturality
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (S : Subgroup G) [S.Normal] (f : A ⟶ B) :
    (groupHomology.H1CoresCoinf A S).map f =
      (groupHomology.H1CoresCoinf B S).map f := by
  sorry
