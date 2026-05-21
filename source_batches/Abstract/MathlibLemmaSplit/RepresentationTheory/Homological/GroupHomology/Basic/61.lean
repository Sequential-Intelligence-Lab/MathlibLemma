import Mathlib

lemma groupHomology.groupHomology_trivial_of_nilpotent_action
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    (hρ : ∀ g, IsNilpotent (A.ρ g)) (n : ℕ) :
    IsNilpotent (groupHomology.groupHomology (k:=k) (G:=G) A n) := by
  sorry
