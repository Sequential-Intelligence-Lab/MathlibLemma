import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem exists_mul_emod_eq_gcd' {k n : ℕ} (hk : Nat.gcd n k < k) :
    ∃ m : ℤ, (n : ℤ) * m % k = Nat.gcd n k := by
  have h3 : ∃ x y : ℤ, (n : ℤ) * x + (k : ℤ) * y = (Nat.gcd n k : ℤ) := by
    refine' ⟨(Nat.gcdA n k : ℤ), (Nat.gcdB n k : ℤ), by
      norm_num [Nat.gcd_eq_gcd_ab n k]
    ⟩
  rcases h3 with ⟨x, y, h_eq⟩
  use x
  have h4 : (n : ℤ) * x % k = (Nat.gcd n k : ℤ) := by
    have h5 : ( (n : ℤ) * x ) % k = ( (Nat.gcd n k : ℤ) ) % k := by
      have h6 : ( (n : ℤ) * x : ℤ ) = ( (Nat.gcd n k : ℤ) - (k : ℤ) * y ) := by
        linarith
      rw [h6]
      have h7 : ((Nat.gcd n k : ℤ) - (k : ℤ) * y) % k = (Nat.gcd n k : ℤ) % k := by
        simp [Int.add_emod, Int.mul_emod, Int.sub_emod]
      exact h7
    have h10 : (Nat.gcd n k : ℤ) % k = (Nat.gcd n k : ℤ) := by
      have h11 : (Nat.gcd n k : ℤ) ≥ 0 := by
        exact_mod_cast show Nat.gcd n k ≥ 0 by omega
      have h12 : (Nat.gcd n k : ℤ) < (k : ℤ) := by
        exact_mod_cast hk
      have h13 : (k : ℤ) > 0 := by
        by_contra h
        push_neg at h
        have h14 : k = 0 := by
          omega
        rw [h14] at hk
        all_goals try { omega }
      have h14 : (Nat.gcd n k : ℤ) % k = (Nat.gcd n k : ℤ) := by
        have h15 : (Nat.gcd n k : ℤ) ≥ 0 := h11
        have h16 : (k : ℤ) > 0 := h13
        have h17 : (Nat.gcd n k : ℤ) < (k : ℤ) := h12
        have h18 : (Nat.gcd n k : ℤ) % k = (Nat.gcd n k : ℤ) := by
          rw [Int.emod_eq_of_lt]
          all_goals omega
        exact h18
      exact h14
    rw [h5, h10]
  exact_mod_cast h4
