import Mathlib

lemma groupHomology.inhomogeneousChains.d_eq_zero_of_trivial_action
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (h : ∀ g, A.ρ g = 𝟙 _) (n : ℕ) :
    groupHomology.inhomogeneousChains.d (k:=k) (G:=G) A n = 0 := by
  sorry
