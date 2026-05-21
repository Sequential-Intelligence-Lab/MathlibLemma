import Mathlib

lemma Commute.pow_eq_pow_iff_of_coprime' {M : Type*} [GroupWithZero M]
    {a b : M} {m n : ℕ} (h : Commute a b) (hc : Nat.Coprime m n) :
    a ^ m = b ^ n ↔ ∃ c, a = c ^ n ∧ b = c ^ m := by
  sorry
