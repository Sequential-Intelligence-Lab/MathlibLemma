import Mathlib

lemma pow_eq_one_of_pow_gcd_eq_one {M : Type*} [Monoid M] {x : M} {m n : ℕ}
    (h : x ^ Nat.gcd m n = 1) (hm : Nat.gcd m n ∣ m) :
    x ^ m = 1 := by
  sorry
