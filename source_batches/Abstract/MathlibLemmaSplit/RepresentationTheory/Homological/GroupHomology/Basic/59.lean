import Mathlib

lemma groupHomology.groupHomology_zero_of_injective_action
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    (hρ : ∀ g, Function.Injective (A.ρ g)) (n : ℕ) (hn : n > 0) :
    IsZero (groupHomology.groupHomology (k:=k) (G:=G) A n) := by
  sorry
