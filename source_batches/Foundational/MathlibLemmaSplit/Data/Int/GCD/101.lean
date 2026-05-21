import Mathlib

lemma pow_orderOf_gcd {G : Type*} [Group G] (x : G) (n : ℕ) :
    x ^ Nat.gcd (orderOf x) n = 1 := by
  sorry
