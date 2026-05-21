import Mathlib

lemma groupHomology.groupHomology_zero_of_split_complex
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    (h : ∀ n, ∃ s,
      (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).d (n+1) n ≫ s =
      𝟙 _) (n : ℕ) :
    IsZero (groupHomology.groupHomology (k:=k) (G:=G) A (n+1)) := by
  sorry
