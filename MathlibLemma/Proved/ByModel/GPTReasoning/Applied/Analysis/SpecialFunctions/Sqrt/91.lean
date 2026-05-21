import Mathlib

lemma sqrt_sup_eq (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    √(max x y) = max (√x) (√y) := by
  by_cases hxy : x ≤ y
  · -- Case x ≤ y, so max x y = y
    have hsqrt : √x ≤ √y := Real.sqrt_le_sqrt hxy
    have hmax : max x y = y := max_eq_right hxy
    -- Now compute both sides using the order info
    simp [hmax, hsqrt, max_eq_right] 
  · -- Case ¬ x ≤ y, so y ≤ x and max x y = x
    have h' : y ≤ x := le_of_not_ge hxy
    have hsqrt : √y ≤ √x := Real.sqrt_le_sqrt h'
    have hmax : max x y = x := max_eq_left h'
    simp [hmax, hsqrt, max_eq_left]