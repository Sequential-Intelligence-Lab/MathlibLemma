import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_sup_eq (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √(max x y) = max (√x) (√y) := by
  have h_main : √(max x y) = max (√x) (√y) := by
    -- Split into cases based on whether x ≤ y or y ≤ x
    cases' le_total x y with h h
    · -- Case 1: x ≤ y
      have h₁ : max x y = y := by
        rw [max_eq_right h]
      have h₂ : √x ≤ √y := by
        apply Real.sqrt_le_sqrt
        exact h
      have h₃ : max (√x) (√y) = √y := by
        rw [max_eq_right h₂]
      rw [h₁, h₃]
    · -- Case 2: y ≤ x
      have h₁ : max x y = x := by
        rw [max_eq_left h]
      have h₂ : √y ≤ √x := by
        apply Real.sqrt_le_sqrt
        exact h
      have h₃ : max (√x) (√y) = √x := by
        rw [max_eq_left h₂]
      rw [h₁, h₃]
  exact h_main
