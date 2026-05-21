import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma pow_coprime_periodic {M : Type*} [Monoid M] {x : M} {m n k : ℕ}
    (hm : x ^ m = 1) (hk : Nat.Coprime m k) :
    x ^ (m * k + n) = x ^ n := by
  have h1 : x ^ (m * k + n) = (x ^ m) ^ k * x ^ n := by
    calc
      x ^ (m * k + n) = x ^ (m * k) * x ^ n := by rw [pow_add]
      _ = (x ^ m) ^ k * x ^ n := by 
        rw [pow_mul]
  rw [h1]
  rw [hm]
  all_goals simp