import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma hasDerivAt_eq_zero_of_const_nhd {f : ℝ → ℝ} {x : ℝ}
    (hconst : ∀ᶠ y in nhds x, f y = f x) :
    HasDerivAt f 0 x := by
  have h₁ : ∀ᶠ (y : ℝ) in nhds x, f y = f x := by
    exact hconst
  
  have h₂ : HasDerivAt (fun _ : ℝ => f x) 0 x := by
    -- The derivative of a constant function is 0.
    simpa using (hasDerivAt_const x (f x))
  
  have h₃ : HasDerivAt f 0 x := by
    -- Since f(y) = f(x) in a neighborhood of x, the derivative of f at x is the same as that of the constant function.
    have h₄ : HasDerivAt f 0 x := by
      apply HasDerivAt.congr_of_eventuallyEq h₂
      filter_upwards [h₁] with y hy
      -- For all y in the neighborhood, f(y) = f(x).
      rw [hy]
      <;> simp
    exact h₄
  
  exact h₃
