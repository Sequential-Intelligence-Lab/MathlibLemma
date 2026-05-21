import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma derivWithin_add_const'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : 𝕜 → F) (c : F) (s : Set 𝕜) :
    derivWithin (fun x => f x + c) s = fun x => derivWithin f s x := by
  have h_main : ∀ (x : 𝕜), derivWithin (fun x => f x + c) s x = derivWithin f s x := by
    intro x
    have h₁ : derivWithin (fun x : 𝕜 => f x + c) s x = derivWithin f s x := by
      -- Case 1: f is differentiable within s at x
      by_cases h : DifferentiableWithinAt 𝕜 f s x
      · -- If f is differentiable within s at x, then (fun x => f x + c) is also differentiable within s at x
        have h₂ : DifferentiableWithinAt 𝕜 (fun x : 𝕜 => f x + c) s x := by
          -- The sum of two differentiable functions is differentiable
          apply DifferentiableWithinAt.add h
          -- The constant function is differentiable
          exact differentiableWithinAt_const _
        -- The derivative of (fun x => f x + c) is the same as the derivative of f
        have h₃ : derivWithin (fun x : 𝕜 => f x + c) s x = derivWithin f s x := by
          -- Use the fact that the derivative of a constant is zero
          have h₄ : derivWithin (fun x : 𝕜 => f x + c) s x = derivWithin f s x + derivWithin (fun x : 𝕜 => c) s x := by
            apply derivWithin_add h
            exact differentiableWithinAt_const _
          -- The derivative of the constant function is zero
          have h₅ : derivWithin (fun x : 𝕜 => c) s x = 0 := by
            simp [derivWithin_const]
          -- Substitute and simplify
          rw [h₄, h₅]
          <;> simp [add_zero]
        -- The result follows
        exact h₃
      · -- Case 2: f is not differentiable within s at x
        have h₂ : ¬DifferentiableWithinAt 𝕜 (fun x : 𝕜 => f x + c) s x := by
          intro h₃
          -- If (fun x => f x + c) is differentiable within s at x, then f is also differentiable within s at x
          have h₄ : DifferentiableWithinAt 𝕜 f s x := by
            -- The difference of two differentiable functions is differentiable
            have h₅ : DifferentiableWithinAt 𝕜 (fun x : 𝕜 => (f x + c) - c) s x := by
              apply DifferentiableWithinAt.sub h₃
              exact differentiableWithinAt_const _
            -- Simplify the expression to get f
            have h₆ : (fun x : 𝕜 => (f x + c) - c) = f := by
              funext x
              simp [add_sub_cancel]
            rw [h₆] at h₅
            exact h₅
          -- Contradiction with the assumption that f is not differentiable within s at x
          exact h h₄
        -- The derivative of (fun x => f x + c) is zero, and the derivative of f is zero
        have h₃ : derivWithin (fun x : 𝕜 => f x + c) s x = 0 := by
          rw [derivWithin_zero_of_not_differentiableWithinAt h₂]
        have h₄ : derivWithin f s x = 0 := by
          rw [derivWithin_zero_of_not_differentiableWithinAt h]
        -- The result follows
        rw [h₃, h₄]
    -- The final result
    exact h₁
  -- The final result
  funext x
  exact h_main x
