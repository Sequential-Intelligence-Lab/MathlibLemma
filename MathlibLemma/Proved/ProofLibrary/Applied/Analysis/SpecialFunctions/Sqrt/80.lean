import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sq_comp_sqrt (f : ℝ → ℝ) :
    (fun x => (√(f x)) ^ 2) = fun x => max 0 (f x) := by
  have h_main : ∀ (y : ℝ), (Real.sqrt y) ^ 2 = max 0 y := by
    intro y
    by_cases hy : y ≥ 0
    · -- Case: y ≥ 0
      have h₁ : Real.sqrt y ≥ 0 := Real.sqrt_nonneg y
      have h₂ : (Real.sqrt y) ^ 2 = y := Real.sq_sqrt hy
      have h₃ : max 0 y = y := by
        rw [max_eq_right hy]
      rw [h₂, h₃]
    · -- Case: y < 0
      have h₁ : Real.sqrt y = 0 := by
        rw [Real.sqrt_eq_zero_of_nonpos] <;> linarith
      have h₂ : (Real.sqrt y) ^ 2 = 0 := by
        rw [h₁]
        <;> norm_num
      have h₃ : max 0 y = 0 := by
        rw [max_eq_left] <;> linarith
      rw [h₂, h₃]
  
  have h_final : (fun x => (√(f x)) ^ 2) = fun x => max 0 (f x) := by
    funext x
    have h₁ : (Real.sqrt (f x)) ^ 2 = max 0 (f x) := h_main (f x)
    exact h₁
  
  exact h_final
