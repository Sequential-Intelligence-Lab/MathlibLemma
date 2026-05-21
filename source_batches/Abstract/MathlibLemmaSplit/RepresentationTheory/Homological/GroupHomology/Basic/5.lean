import Mathlib

lemma Rep.Tor_succ_of_projective_left
    (k G : Type*) [CommRing k] [Group G]
    (X Y : Rep k G) [Projective X] (n : ℕ) :
    IsZero (((Rep.Tor k G (n + 1)).obj X).obj Y) := by
  sorry
