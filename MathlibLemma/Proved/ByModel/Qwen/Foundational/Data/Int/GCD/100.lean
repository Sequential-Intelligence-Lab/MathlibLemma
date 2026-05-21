import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma pow_coprime_periodic {M : Type*} [Monoid M] {x : M} {m n k : ℕ}
    (hm : x ^ m = 1) (hk : Nat.Coprime m k) :
    x ^ (m * k + n) = x ^ n := by
  rw [pow_add, pow_mul, hm, one_pow, one_mul]