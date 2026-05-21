import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem pow_lcm_eq_one {M : Type*} [Monoid M] {x : M} {m n : ℕ}
    (hm : x ^ m = 1) (hn : x ^ n = 1) :
    x ^ Nat.lcm m n = 1 := by
  have h3 : m ∣ Nat.lcm m n := by
    exact Nat.dvd_lcm_left m n
  rcases h3 with ⟨k, hk⟩
  have h5 : x ^ Nat.lcm m n = (x ^ m) ^ k := by
    rw [show Nat.lcm m n = m * k by linarith]
    rw [pow_mul]
  rw [h5]
  rw [hm]
  all_goals simp