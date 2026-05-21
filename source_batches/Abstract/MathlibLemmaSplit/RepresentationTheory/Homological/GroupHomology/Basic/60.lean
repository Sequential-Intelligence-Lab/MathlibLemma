import Mathlib

lemma groupHomology.groupHomology_nontrivial_of_nontrivial_action
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    (g : G) (hg : A.ρ g ≠ 𝟙 _) :
    Nonempty (Σ n, Nonempty (groupHomology.groupHomology (k:=k) (G:=G) A n)) := by
  sorry
