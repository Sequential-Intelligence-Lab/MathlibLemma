import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma RCLike.star_pow (K : Type*) [RCLike K] (z : K) (n : ℕ) :
    star (z ^ n) = (star z) ^ n := by
  have h_base : star (z ^ 0) = (star z) ^ 0 := by
    simp [pow_zero]
    <;>
    simp_all [star_one]
    <;>
    norm_num
    <;>
    simp_all [star_one]
  
  have h_inductive_step : ∀ (k : ℕ), star (z ^ k) = (star z) ^ k → star (z ^ (k + 1)) = (star z) ^ (k + 1) := by
    intro k hk
    calc
      star (z ^ (k + 1)) = star (z ^ k * z) := by
        simp [pow_succ]
      _ = star z * star (z ^ k) := by
        -- Use the property of the star operation on products (antiautomorphism)
        rw [star_mul]
        <;>
        simp [hk]
        <;>
        ring_nf
      _ = star z * (star z) ^ k := by rw [hk]
      _ = (star z) ^ (k + 1) := by
        -- Simplify the expression using properties of powers
        simp [pow_succ, mul_assoc]
        <;>
        ring_nf
        <;>
        simp_all [mul_assoc]
        <;>
        try
          {
            simp_all [pow_succ, mul_assoc]
            <;>
            ring_nf
            <;>
            simp_all [mul_assoc]
          }
  
  have h_main : star (z ^ n) = (star z) ^ n := by
    have h₁ : ∀ n : ℕ, star (z ^ n) = (star z) ^ n := by
      intro n
      induction n with
      | zero =>
        -- Base case: n = 0
        simpa using h_base
      | succ n ih =>
        -- Inductive step: assume the statement holds for n, prove for n+1
        simpa using h_inductive_step n ih
    -- Apply the general statement to the specific n
    apply h₁
  
  apply h_main