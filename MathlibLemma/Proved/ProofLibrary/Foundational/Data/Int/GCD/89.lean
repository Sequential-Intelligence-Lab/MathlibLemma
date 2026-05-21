import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Int.gcd_dvd_iff' (a b c : ℤ) :
    (Int.gcd a b : ℤ) ∣ c ↔ ∃ x y : ℤ, c = a * x + b * y := by
  have h_imp : (Int.gcd a b : ℤ) ∣ c → ∃ x y : ℤ, c = a * x + b * y := by
    intro h
    have h₁ : (a : ℤ) * (Int.gcdA a b) + (b : ℤ) * (Int.gcdB a b) = (Int.gcd a b : ℤ) := by
      have h₂ := Int.gcd_eq_gcd_ab a b
      norm_cast at h₂ ⊢
      <;> simp_all [Int.gcd]
      <;> ring_nf at *
      <;> linarith
    -- Obtain k such that c = k * gcd(a, b)
    obtain ⟨k, hk⟩ := h
    use k * Int.gcdA a b, k * Int.gcdB a b
    calc
      c = (Int.gcd a b : ℤ) * k := by
        rw [hk]
        <;> ring
      _ = (a * (Int.gcdA a b) + b * (Int.gcdB a b)) * k := by
        rw [h₁]
        <;> ring
      _ = a * (k * Int.gcdA a b) + b * (k * Int.gcdB a b) := by
        ring
      _ = a * (k * Int.gcdA a b) + b * (k * Int.gcdB a b) := by rfl
  
  have h_conv : (∃ x y : ℤ, c = a * x + b * y) → (Int.gcd a b : ℤ) ∣ c := by
    intro h
    obtain ⟨x, y, hc⟩ := h
    have h₁ : (Int.gcd a b : ℤ) ∣ a := by
      exact Int.gcd_dvd_left a b
    have h₂ : (Int.gcd a b : ℤ) ∣ b := by
      exact Int.gcd_dvd_right a b
    have h₃ : (Int.gcd a b : ℤ) ∣ a * x := by
      exact dvd_mul_of_dvd_left h₁ x
    have h₄ : (Int.gcd a b : ℤ) ∣ b * y := by
      exact dvd_mul_of_dvd_left h₂ y
    have h₅ : (Int.gcd a b : ℤ) ∣ a * x + b * y := by
      exact dvd_add h₃ h₄
    have h₆ : (Int.gcd a b : ℤ) ∣ c := by
      rw [hc] at *
      exact h₅
    exact h₆
  
  have h_main : (Int.gcd a b : ℤ) ∣ c ↔ ∃ x y : ℤ, c = a * x + b * y := by
    constructor
    · -- Prove the forward direction: if (Int.gcd a b : ℤ) ∣ c, then ∃ x y : ℤ, c = a * x + b * y
      intro h
      exact h_imp h
    · -- Prove the backward direction: if ∃ x y : ℤ, c = a * x + b * y, then (Int.gcd a b : ℤ) ∣ c
      intro h
      exact h_conv h
  
  exact h_main
