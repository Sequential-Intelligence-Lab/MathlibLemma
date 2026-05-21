import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_inf_eq (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √(min x y) = min (√x) (√y) := by
  have h₁ : x ≤ y ∨ y ≤ x := by
    -- Prove that either x ≤ y or y ≤ x using the total order of real numbers.
    exact le_total x y
  
  cases h₁ with
  | inl h₁ =>
    -- Case: x ≤ y
    have h₂ : min x y = x := by
      -- Since x ≤ y, the minimum is x.
      rw [min_eq_left h₁]
    have h₃ : √(min x y) = √x := by
      -- Substitute min x y with x.
      rw [h₂]
    have h₄ : √x ≤ √y := by
      -- Since x ≤ y and square root is monotonic, √x ≤ √y.
      apply Real.sqrt_le_sqrt
      exact h₁
    have h₅ : min (√x) (√y) = √x := by
      -- Since √x ≤ √y, the minimum is √x.
      rw [min_eq_left h₄]
    -- Combine the results to get the final equality.
    rw [h₃, h₅]
  | inr h₁ =>
    -- Case: y ≤ x
    have h₂ : min x y = y := by
      -- Since y ≤ x, the minimum is y.
      rw [min_eq_right h₁]
    have h₃ : √(min x y) = √y := by
      -- Substitute min x y with y.
      rw [h₂]
    have h₄ : √y ≤ √x := by
      -- Since y ≤ x and square root is monotonic, √y ≤ √x.
      apply Real.sqrt_le_sqrt
      exact h₁
    have h₅ : min (√x) (√y) = √y := by
      -- Since √y ≤ √x, the minimum is √y.
      rw [min_eq_right h₄]
    -- Combine the results to get the final equality.
    rw [h₃, h₅]
