import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Int.gcd_eq_one_of_isCoprime {a b : ℤ} (h : IsCoprime a b) :
    Int.gcd a b = 1 := by
  rcases h with ⟨x, y, h_eq⟩
  have h1 : (Int.gcd a b : ℤ) ∣ a := by 
    apply Int.gcd_dvd_left
  have h2 : (Int.gcd a b : ℤ) ∣ b := by 
    apply Int.gcd_dvd_right
  have h3 : (Int.gcd a b : ℤ) ∣ (a * x + b * y) := by
    apply Dvd.dvd.add
    · -- `gcd a b` divides `a`, so it divides `a * x`
      have h4 : (Int.gcd a b : ℤ) ∣ (a * x) := by
        exact dvd_mul_of_dvd_left h1 x
      exact h4
    · -- `gcd a b` divides `b`, so it divides `b * y`
      have h5 : (Int.gcd a b : ℤ) ∣ (b * y) := by
        exact dvd_mul_of_dvd_left h2 y
      exact h5
  rw [show a * x + b * y = 1 by linarith] at h3
  have h4 : (Int.gcd a b : ℤ) ∣ 1 := h3
  have h5 : (Int.gcd a b : ℤ) = 1 ∨ (Int.gcd a b : ℤ) = -1 := by
    have h6 : (Int.gcd a b : ℤ) ∣ 1 := h4
    have h7 : (Int.gcd a b : ℤ) ≤ 1 := by 
      exact Int.le_of_dvd (by norm_num) h6
    have h8 : (Int.gcd a b : ℤ) ≥ -1 := by
      have h9 : -( (Int.gcd a b : ℤ) ) ∣ 1 := by 
        exact Int.neg_dvd.2 h6
      have h10 : -( (Int.gcd a b : ℤ) ) ≤ 1 := by 
        exact Int.le_of_dvd (by norm_num) h9
      omega
    interval_cases (Int.gcd a b : ℤ) <;> tauto
  have h6 : (Int.gcd a b : ℤ) ≥ 0 := by
    apply Int.ofNat_nonneg
  cases h5 with
  | inl h7 =>
    have h8 : (Int.gcd a b : ℤ) = 1 := h7
    have h9 : Int.gcd a b = 1 := by
      exact_mod_cast h8
    exact h9
  | inr h7 =>
    have h8 : (Int.gcd a b : ℤ) = -1 := h7
    omega