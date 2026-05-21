import Mathlib

lemma groupHomology.H1_trivialRep_zero
    {k G : Type*} [CommRing k] [Group G] [Finite G]
    (n : ℕ) :
    groupHomology (Rep.trivial G k) (n + 1) = 0 := by
  sorry
