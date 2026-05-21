import Mathlib

lemma Rep.Tor_obj_zero_left (k G : Type*) [CommRing k] [Group G]
    (n : ℕ) (X : Rep k G) :
    ((Rep.Tor k G n).obj (0 : Rep k G)).obj X ≅ 0 := by
  sorry
