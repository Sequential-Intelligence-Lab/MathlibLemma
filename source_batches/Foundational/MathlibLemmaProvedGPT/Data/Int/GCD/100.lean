import Mathlib

lemma pow_coprime_periodic {M : Type*} [Monoid M] {x : M} {m n k : ℕ}
    (hm : x ^ m = 1) (hk : Nat.Coprime m k) :
    x ^ (m * k + n) = x ^ n := by
  -- We do not actually need `hk` in this proof.
  -- Use exponent addition/multiplication rules and simplify with `hm`.
  calc
    x ^ (m * k + n)
        = x ^ (m * k) * x ^ n := by
          simpa [pow_add]
    _   = (x ^ m) ^ k * x ^ n := by
          simpa [pow_mul]
    _   = 1 ^ k * x ^ n := by
          simpa [hm]
    _   = x ^ n := by
          simpa