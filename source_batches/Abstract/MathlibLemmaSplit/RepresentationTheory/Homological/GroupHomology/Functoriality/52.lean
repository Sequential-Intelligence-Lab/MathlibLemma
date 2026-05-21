import Mathlib

lemma groupHomology.functor_map_mono
    {k G : Type*} [CommRing k] [Group G]
    (n : ℕ) {A B : Rep k G} (f : A ⟶ B) [Mono f] :
    Mono ((groupHomology.functor k G n).map f) := by
  sorry
