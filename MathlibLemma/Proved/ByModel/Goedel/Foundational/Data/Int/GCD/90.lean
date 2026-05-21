import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Int.gcd_mul_self_left (a b : ℤ) :
    Int.gcd (a * b) a = |a| := by
  have h₁ : (a : ℤ) ∣ a * b := by
    use b
    <;> ring
    <;>
    simp [mul_comm]
    <;>
    ring_nf
    <;>
    simp_all
  
  have h₂ : Int.gcd (a * b) a = Int.gcd a 0 := by
    have h₃ : Int.gcd (a * b) a = Int.gcd a (a * b % a) := by
      rw [← Int.gcd_comm]
      <;>
      simp [Int.gcd_comm]
      <;>
      rw [← Int.emod_add_ediv (a * b) a]
      <;>
      simp [Int.gcd_comm, Int.gcd_add_mul_right_right, Int.gcd_assoc]
      <;>
      ring_nf
      <;>
      simp [Int.gcd_comm]
      <;>
      linarith
    have h₄ : a * b % a = 0 := by
      have h₅ : (a : ℤ) ∣ a * b := h₁
      have h₆ : a * b % a = 0 := by
        exact Int.emod_eq_zero_of_dvd h₅
      exact h₆
    rw [h₃, h₄]
    <;>
    simp [Int.gcd_zero_right]
    <;>
    rfl
  
  have h₃ : Int.gcd a 0 = |a| := by
    simp [Int.gcd_zero_right, abs_eq_max_neg]
    <;>
    (try cases' le_total 0 a with h h <;>
    simp_all [abs_of_nonneg, abs_of_nonpos, max_eq_right, max_eq_left, le_of_lt])
    <;>
    (try omega)
    <;>
    (try linarith)
  
  have h₄ : Int.gcd (a * b) a = |a| := by
    rw [h₂]
    <;>
    rw [h₃]
    <;>
    rfl
  
  exact h₄