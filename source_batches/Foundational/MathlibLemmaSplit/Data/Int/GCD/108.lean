import Mathlib

lemma pow_eq_pow_iff_of_gcd_one {α : Type*} [CommGroupWithZero α]
    {a b : α} {m n : ℕ} (h : Nat.gcd m n = 1) :
    a ^ m = b ^ n ↔ ∃ c, a = c ^ n ∧ b = c ^ m := by
  sorry
