import Mathlib

lemma groupHomology.functor_map_epi
    {k G : Type*} [CommRing k] [Group G]
    (n : ℕ) {A B : Rep k G} (f : A ⟶ B) [Epi f] :
    Epi ((groupHomology.functor k G n).map f) := by
  sorry
