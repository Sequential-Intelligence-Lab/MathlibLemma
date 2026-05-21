import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Int.gcd_mul_self_right (a b : ℤ) :
    Int.gcd a (a * b) = |a| := by
  have h₁ : (a * b).natAbs = a.natAbs * b.natAbs := by
    rw [Int.natAbs_mul]
    <;>
    simp [Int.natAbs_mul]
    <;>
    ring_nf
    <;>
    norm_cast
  
  have h₂ : Int.gcd a (a * b) = Nat.gcd a.natAbs (a.natAbs * b.natAbs) := by
    rw [Int.gcd]
    <;>
    simp_all [h₁]
    <;>
    ring_nf
    <;>
    norm_cast
  
  have h₃ : ∀ (m n : ℕ), Nat.gcd m (m * n) = m := by
    intro m n
    have h₃₁ : Nat.gcd m (m * n) = m := by
      apply Nat.gcd_eq_left
      <;>
      exact ⟨n, by ring⟩
    exact h₃₁
  
  have h₄ : Nat.gcd a.natAbs (a.natAbs * b.natAbs) = a.natAbs := by
    have h₄₁ : Nat.gcd a.natAbs (a.natAbs * b.natAbs) = a.natAbs := by
      apply h₃
    exact h₄₁
  
  have h₅ : Int.gcd a (a * b) = a.natAbs := by
    rw [h₂]
    rw [h₄]
  
  have h₆ : a.natAbs = |a| := by
    simp [Int.natAbs_eq_iff]
    <;>
    aesop
  
  have h₇ : Int.gcd a (a * b) = |a| := by
    rw [h₅]
    <;>
    rw [h₆]
  
  apply h₇
