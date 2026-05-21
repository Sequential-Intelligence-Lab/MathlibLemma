import Mathlib

lemma Rep.Tor_obj_zero_right (k G : Type*) [CommRing k] [Group G]
    (n : ℕ) (X : Rep k G) :
    ((Rep.Tor k G n).obj X).obj (0 : Rep k G) ≅ 0 := by
  sorry
