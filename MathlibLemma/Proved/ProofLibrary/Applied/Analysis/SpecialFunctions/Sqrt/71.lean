import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_hasDerivWithinAt_Ici {x : ℝ} (hx : 0 < x) :
    HasDerivWithinAt Real.sqrt (1 / (2 * √x)) (Set.Ici 0) x := by
  have h_deriv_at : HasDerivAt Real.sqrt (1 / (2 * √x)) x := by
    -- Use the known derivative of the square root function
    have h : HasDerivAt Real.sqrt (1 / (2 * √x)) x := by
      apply Real.hasDerivAt_sqrt
      <;> linarith
    exact h
  
  have h_main : HasDerivWithinAt Real.sqrt (1 / (2 * √x)) (Set.Ici 0) x := by
    -- Convert the derivative from `HasDerivAt` to `HasDerivWithinAt` for the set `Set.Ici 0`
    have h₁ : HasDerivWithinAt Real.sqrt (1 / (2 * √x)) (Set.Ici 0) x := by
      apply h_deriv_at.hasDerivWithinAt
    exact h₁
  
  exact h_main
