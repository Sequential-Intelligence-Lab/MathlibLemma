import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma pow_lcm_eq_one {M : Type*} [Monoid M] {x : M} {m n : ℕ}
    (hm : x ^ m = 1) (hn : x ^ n = 1) :
    x ^ Nat.lcm m n = 1 := by
  have h_dvd : m ∣ Nat.lcm m n := by
    apply Nat.dvd_lcm_left
  
  have h_exists_t : ∃ (t : ℕ), Nat.lcm m n = m * t := by
    obtain ⟨t, ht⟩ := h_dvd
    exact ⟨t, by linarith⟩
  
  have h_main : x ^ Nat.lcm m n = 1 := by
    obtain ⟨t, ht⟩ := h_exists_t
    have h1 : x ^ Nat.lcm m n = x ^ (m * t) := by
      rw [ht]
    rw [h1]
    have h2 : x ^ (m * t) = (x ^ m) ^ t := by
      rw [pow_mul]
    rw [h2]
    rw [hm]
    simp [one_pow]
  
  apply h_main