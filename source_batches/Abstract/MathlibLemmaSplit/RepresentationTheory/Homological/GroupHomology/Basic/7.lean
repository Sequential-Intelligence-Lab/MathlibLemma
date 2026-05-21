import Mathlib

lemma Rep.Tor_succ_eq_ker_coker
    (k G : Type*) [CommRing k] [Group G]
    (X Y : Rep k G) (n : ℕ) :
    Nonempty (ShortExact
      (((Rep.Tor k G (n + 1)).obj X).obj Y)
      (((Rep.Tor k G n).obj X).obj Y)
      (((Rep.Tor k G n).obj X).obj Y)) := by
  sorry
