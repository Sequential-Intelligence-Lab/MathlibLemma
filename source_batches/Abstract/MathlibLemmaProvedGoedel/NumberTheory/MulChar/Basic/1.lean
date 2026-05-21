import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma MulChar.eq_on_powers_of_units {R : Type*} [CommMonoidWithZero R]
    {R' : Type*} [CommMonoidWithZero R'] {χ χ' : MulChar R R'}
    (h : ∀ u : Rˣ, χ u = χ' u) (u : Rˣ) (n : ℕ) :
    χ (u ^ n : Rˣ) = χ' (u ^ n : Rˣ) := by
  have h₅ : χ ((↑u : R) ^ n) = (χ (↑u : R)) ^ n := by
    have h₅₁ : χ ((↑u : R) ^ n) = (χ (↑u : R)) ^ n := by
      -- Use the property of multiplicative characters to pull out the power
      calc
        χ ((↑u : R) ^ n) = (χ (↑u : R)) ^ n := by
          -- Use the fact that χ is a monoid homomorphism
          have h₅₂ : ∀ (x : R) (n : ℕ), χ (x ^ n) = (χ x) ^ n := by
            intro x n
            induction n with
            | zero =>
              simp [pow_zero, χ.map_one]
            | succ n ih =>
              rw [pow_succ]
              simp [ih, χ.map_mul, pow_succ, mul_comm]
              <;>
                simp_all [pow_succ, mul_comm]
              <;>
                ring_nf at *
              <;>
                simp_all [pow_succ, mul_comm]
          exact h₅₂ (↑u : R) n
        _ = (χ (↑u : R)) ^ n := by rfl
    exact h₅₁
  
  have h₆ : χ' ((↑u : R) ^ n) = (χ' (↑u : R)) ^ n := by
    have h₆₁ : χ' ((↑u : R) ^ n) = (χ' (↑u : R)) ^ n := by
      -- Use the property of multiplicative characters to pull out the power
      calc
        χ' ((↑u : R) ^ n) = (χ' (↑u : R)) ^ n := by
          -- Use the fact that χ' is a monoid homomorphism
          have h₆₂ : ∀ (x : R) (n : ℕ), χ' (x ^ n) = (χ' x) ^ n := by
            intro x n
            induction n with
            | zero =>
              simp [pow_zero, χ'.map_one]
            | succ n ih =>
              rw [pow_succ]
              simp [ih, χ'.map_mul, pow_succ, mul_comm]
              <;>
                simp_all [pow_succ, mul_comm]
              <;>
                ring_nf at *
              <;>
                simp_all [pow_succ, mul_comm]
          exact h₆₂ (↑u : R) n
        _ = (χ' (↑u : R)) ^ n := by rfl
    exact h₆₁
  
  have h₇ : χ (↑u : R) = χ' (↑u : R) := by
    have h₇₁ : χ (↑u : R) = χ' (↑u : R) := by
      have h₇₂ : χ u = χ' u := h u
      -- Since u is a unit, we can use the fact that χ and χ' agree on units
      -- and the coercion from Rˣ to R is the same as the inclusion map.
      simpa using h₇₂
    exact h₇₁
  
  have h₈ : (χ (↑u : R)) ^ n = (χ' (↑u : R)) ^ n := by
    rw [h₇]
    <;>
    simp_all [pow_mul]
  
  have h₉ : χ ((↑u : R) ^ n) = χ' ((↑u : R) ^ n) := by
    calc
      χ ((↑u : R) ^ n) = (χ (↑u : R)) ^ n := h₅
      _ = (χ' (↑u : R)) ^ n := by rw [h₈]
      _ = χ' ((↑u : R) ^ n) := by rw [h₆]
  
  have h₁₀ : χ (u ^ n : Rˣ) = χ ((↑u : R) ^ n) := by
    simp [pow_mul]
    <;> norm_cast
    <;> simp_all [MulChar.map_pow]
    <;> rfl
  
  have h₁₁ : χ' (u ^ n : Rˣ) = χ' ((↑u : R) ^ n) := by
    simp [pow_mul]
    <;> norm_cast
    <;> simp_all [MulChar.map_pow]
    <;> rfl
  
  have h₁₂ : χ (u ^ n : Rˣ) = χ' (u ^ n : Rˣ) := by
    calc
      χ (u ^ n : Rˣ) = χ ((↑u : R) ^ n) := h₁₀
      _ = χ' ((↑u : R) ^ n) := h₉
      _ = χ' (u ^ n : Rˣ) := by rw [h₁₁]
  
  exact h₁₂