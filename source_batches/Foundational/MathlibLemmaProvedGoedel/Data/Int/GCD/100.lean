import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma pow_coprime_periodic {M : Type*} [Monoid M] {x : M} {m n k : ℕ}
    (hm : x ^ m = 1) (hk : Nat.Coprime m k) :
    x ^ (m * k + n) = x ^ n := by
  have h1 : x ^ (m * k) = 1 := by
    calc
      x ^ (m * k) = (x ^ m) ^ k := by
        rw [← pow_mul]
        <;> simp [pow_mul]
      _ = 1 ^ k := by rw [hm]
      _ = 1 := by simp
  
  have h2 : x ^ (m * k + n) = x ^ n := by
    calc
      x ^ (m * k + n) = x ^ (m * k) * x ^ n := by
        rw [pow_add]
      _ = 1 * x ^ n := by rw [h1]
      _ = x ^ n := by simp
  
  exact h2