import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_map_inf {α} {f g : α → ℝ} :
    (fun x => √(min (f x) (g x))) = fun x => min (√(f x)) (√(g x)) := by
  have h_main : ∀ (x : α), √(min (f x) (g x)) = min (√(f x)) (√(g x)) := by
    intro x
    by_cases h : f x ≤ 0 ∨ g x ≤ 0
    · -- Case 1: Either f x ≤ 0 or g x ≤ 0
      have h₁ : √(min (f x) (g x)) = 0 := by
        -- Prove that √(min (f x) (g x)) = 0
        have h₂ : min (f x) (g x) ≤ 0 := by
          -- Prove that min (f x) (g x) ≤ 0
          cases h with
          | inl h₃ =>
            -- Subcase: f x ≤ 0
            have h₄ : f x ≤ 0 := h₃
            have h₅ : min (f x) (g x) ≤ f x := by
              apply min_le_left
            linarith
          | inr h₃ =>
            -- Subcase: g x ≤ 0
            have h₄ : g x ≤ 0 := h₃
            have h₅ : min (f x) (g x) ≤ g x := by
              apply min_le_right
            linarith
        -- Since min (f x) (g x) ≤ 0, √(min (f x) (g x)) = 0
        have h₃ : Real.sqrt (min (f x) (g x)) = 0 := by
          rw [Real.sqrt_eq_zero_of_nonpos] <;> linarith [min_le_left (f x) (g x), min_le_right (f x) (g x)]
        exact h₃
      have h₂ : min (√(f x)) (√(g x)) = 0 := by
        -- Prove that min (√(f x)) (√(g x)) = 0
        cases h with
        | inl h₃ =>
          -- Subcase: f x ≤ 0
          have h₄ : f x ≤ 0 := h₃
          have h₅ : Real.sqrt (f x) = 0 := by
            rw [Real.sqrt_eq_zero_of_nonpos] <;> linarith
          have h₆ : min (Real.sqrt (f x)) (Real.sqrt (g x)) = 0 := by
            rw [h₅]
            simp [min_eq_left]
            <;>
            (try norm_num) <;>
            (try linarith [Real.sqrt_nonneg (g x)])
          exact h₆
        | inr h₃ =>
          -- Subcase: g x ≤ 0
          have h₄ : g x ≤ 0 := h₃
          have h₅ : Real.sqrt (g x) = 0 := by
            rw [Real.sqrt_eq_zero_of_nonpos] <;> linarith
          have h₆ : min (Real.sqrt (f x)) (Real.sqrt (g x)) = 0 := by
            rw [h₅]
            simp [min_eq_right]
            <;>
            (try norm_num) <;>
            (try linarith [Real.sqrt_nonneg (f x)])
          exact h₆
      -- Combine the results to get the final equality
      linarith
    · -- Case 2: f x > 0 and g x > 0
      have h₁ : f x > 0 := by
        by_contra h₁
        have h₂ : f x ≤ 0 := by linarith
        have h₃ : f x ≤ 0 ∨ g x ≤ 0 := Or.inl h₂
        contradiction
      have h₂ : g x > 0 := by
        by_contra h₂
        have h₃ : g x ≤ 0 := by linarith
        have h₄ : f x ≤ 0 ∨ g x ≤ 0 := Or.inr h₃
        contradiction
      -- Since f x > 0 and g x > 0, we can use the monotonicity of the square root function
      have h₃ : 0 ≤ f x := by linarith
      have h₄ : 0 ≤ g x := by linarith
      have h₅ : 0 ≤ min (f x) (g x) := by
        cases' le_total (f x) (g x) with h₅ h₅ <;>
          simp_all [min_eq_left, min_eq_right] <;>
          linarith
      -- Use the property of the square root function to show the equality
      have h₆ : Real.sqrt (min (f x) (g x)) = min (Real.sqrt (f x)) (Real.sqrt (g x)) := by
        have h₇ : Real.sqrt (min (f x) (g x)) = Real.sqrt (min (f x) (g x)) := rfl
        rw [h₇]
        -- Use the fact that the square root function is monotonic to show the equality
        have h₈ : min (Real.sqrt (f x)) (Real.sqrt (g x)) = Real.sqrt (min (f x) (g x)) := by
          -- Consider the two cases for the minimum
          cases' le_total (f x) (g x) with h₉ h₉ <;>
            simp_all [min_eq_left, min_eq_right, Real.sqrt_le_sqrt] <;>
            (try { nlinarith [Real.sqrt_nonneg (f x), Real.sqrt_nonneg (g x), Real.sq_sqrt (show 0 ≤ f x by linarith), Real.sq_sqrt (show 0 ≤ g x by linarith)] }) <;>
            (try {
              have h₁₀ : 0 ≤ Real.sqrt (f x) := Real.sqrt_nonneg (f x)
              have h₁₁ : 0 ≤ Real.sqrt (g x) := Real.sqrt_nonneg (g x)
              have h₁₂ : 0 ≤ Real.sqrt (f x) * Real.sqrt (g x) := by positivity
              nlinarith [Real.sq_sqrt (show 0 ≤ f x by linarith), Real.sq_sqrt (show 0 ≤ g x by linarith)]
            })
          <;>
          (try {
            have h₁₀ : 0 ≤ Real.sqrt (f x) := Real.sqrt_nonneg (f x)
            have h₁₁ : 0 ≤ Real.sqrt (g x) := Real.sqrt_nonneg (g x)
            have h₁₂ : 0 ≤ Real.sqrt (f x) * Real.sqrt (g x) := by positivity
            nlinarith [Real.sq_sqrt (show 0 ≤ f x by linarith), Real.sq_sqrt (show 0 ≤ g x by linarith)]
          })
        rw [h₈]
        <;>
        (try { linarith }) <;>
        (try { nlinarith })
      -- Combine the results to get the final equality
      exact h₆
  -- Prove that the two functions are equal by showing they are equal at every point
  funext x
  apply h_main
