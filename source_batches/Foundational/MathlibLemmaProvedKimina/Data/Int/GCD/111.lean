import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem exists_mul_emod_eq_one_of_coprime' {k n : ℕ} (hkn : Nat.Coprime n k) (hk : 1 < k) :
    ∃ m : ℤ, (n : ℤ) * m % k = 1 := by
  have h1 : Nat.Coprime n k := hkn
  have h2 : Nat.gcd n k = 1 := by
    rw [Nat.coprime_iff_gcd_eq_one] at h1
    tauto
  have h3 : ∃ x y : ℤ, (n : ℤ) * x + (k : ℤ) * y = 1 := by
    have h4 : (n : ℕ) * (Nat.gcdA n k) + (k : ℕ) * (Nat.gcdB n k) = (1 : ℕ) := by
      have h5 : (n : ℕ) * (Nat.gcdA n k) + (k : ℕ) * (Nat.gcdB n k) = (Nat.gcd n k : ℕ) := by
        rw [Nat.gcd_eq_gcd_ab n k]
      rw [h5]
      rw [h2]
      all_goals norm_num
    refine ⟨(Nat.gcdA n k : ℤ), (Nat.gcdB n k : ℤ), ?_⟩
    have h6 : (n : ℤ) * (Nat.gcdA n k : ℤ) + (k : ℤ) * (Nat.gcdB n k : ℤ) = (1 : ℤ) := by
      have h7 : (n : ℕ) * (Nat.gcdA n k) + (k : ℕ) * (Nat.gcdB n k) = (1 : ℕ) := h4
      exact_mod_cast h7
    linarith
  rcases h3 with ⟨x, y, h_eq⟩
  have h6 : (n : ℤ) * x % k = 1 := by
    have h7 : (n : ℤ) * x + (k : ℤ) * y = 1 := h_eq
    have h10 : (1 : ℤ) % k = 1 := by
      have hk1 : k > 1 := by linarith
      have h14 : (k : ℤ) > (1 : ℤ) := by exact_mod_cast (show k > 1 by linarith)
      have h15 : (1 : ℤ) % (k : ℤ) = 1 := by
        rw [Int.emod_eq_of_lt]
        all_goals
          omega
      exact_mod_cast h15
    have h11 : ((n : ℤ) * x + (k : ℤ) * y : ℤ) % k = (1 : ℤ) % k := by
      rw [h7]
    have h12 : ((n : ℤ) * x + (k : ℤ) * y : ℤ) % k = ((n : ℤ) * x % k + ( (k : ℤ) * y ) % k) % k := by
      simp [Int.add_emod]
    have h13 : ( (k : ℤ) * y ) % k = 0 := by
      simp [Int.mul_emod, Int.emod_self]
    rw [h12] at h11
    rw [h13] at h11
    have h14 : (n : ℤ) * x % k = (1 : ℤ) % k := by
      simp at h11 ⊢
      all_goals omega
    rw [h14]
    rw [h10]
  refine ⟨x, ?_⟩
  exact h6