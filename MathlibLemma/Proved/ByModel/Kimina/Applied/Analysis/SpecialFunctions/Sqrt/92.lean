import Mathlib

open Real

lemma sqrt_inf_eq (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √(min x y) = min (√x) (√y) := by
  cases le_total x y with
  | inl h =>
    have h1 : min x y = x := by
      apply min_eq_left
      linarith
    rw [h1]
    have h2 : √x ≤ √y := by
      apply Real.sqrt_le_sqrt
      linarith
    have h3 : min (√x) (√y) = √x := by
      apply min_eq_left
      linarith
    rw [h3]
  | inr h =>
    have h1 : min x y = y := by
      apply min_eq_right
      linarith
    rw [h1]
    have h2 : √y ≤ √x := by
      apply Real.sqrt_le_sqrt
      linarith
    have h3 : min (√x) (√y) = √y := by
      apply min_eq_right
      linarith
    rw [h3]