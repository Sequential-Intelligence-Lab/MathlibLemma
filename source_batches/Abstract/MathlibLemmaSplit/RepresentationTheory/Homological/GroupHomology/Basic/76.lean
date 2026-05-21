import Mathlib

lemma groupHomology.groupHomologyπ_epi
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    Epi (groupHomology.groupHomology.π (k:=k) (G:=G) A n) := by
  sorry
