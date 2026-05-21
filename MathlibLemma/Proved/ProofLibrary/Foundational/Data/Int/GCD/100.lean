import Mathlib

lemma pow_coprime_periodic {M : Type*} [Monoid M] {x : M} {m n k : ℕ}
    (hm : x ^ m = 1) (hk : Nat.Coprime m k) :
    x ^ (m * k + n) = x ^ n := by
  calc
    x ^ (m * k + n)
        = x ^ (m * k) * x ^ n := by
          simpa [pow_add]
    _   = (x ^ m) ^ k * x ^ n := by
          simpa [pow_mul]
    _   = x ^ n := by
          -- Here (x ^ m) ^ k = 1 by hm and one_pow
          simpa [hm]
