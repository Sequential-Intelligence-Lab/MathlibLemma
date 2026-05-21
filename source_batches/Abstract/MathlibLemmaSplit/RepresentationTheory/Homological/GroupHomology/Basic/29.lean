import Mathlib

lemma groupHomology.groupHomology_of_trivial_rep
    {k G : Type*} [CommRing k] [Group G]
    (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (Rep.trivial k G k) n ≅
      (Tor (ModuleCat.of k k) n) := by
  sorry
