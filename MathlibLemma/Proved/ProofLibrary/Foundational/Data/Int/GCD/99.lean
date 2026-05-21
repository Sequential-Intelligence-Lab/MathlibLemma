import Mathlib

lemma pow_lcm_eq_one {M : Type*} [Monoid M] {x : M} {m n : ℕ}
    (hm : x ^ m = 1) (hn : x ^ n = 1) :
    x ^ Nat.lcm m n = 1 := by
  -- Use that m divides lcm m n to write lcm m n = m * k
  rcases Nat.dvd_lcm_left m n with ⟨k, hk⟩
  -- Rewrite the exponent and simplify using pow_mul and hm
  simpa [hk, pow_mul, hm]
