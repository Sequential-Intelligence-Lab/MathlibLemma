import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma dotProduct_self_nonneg
    {m : Type _} [Fintype m]
    (v : m → ℝ) :
    0 ≤ dotProduct v v := by
  have h_sum_nonneg : 0 ≤ ∑ i : m, (v i)^2 := by
    apply Finset.sum_nonneg
    intro i _
    -- Each term (v i)^2 is non-negative because squares of real numbers are non-negative.
    nlinarith [sq_nonneg (v i)]
  
  have h_main : 0 ≤ dotProduct v v := by
    -- By definition, dotProduct v v is equal to the sum of squares of v i.
    have h₁ : dotProduct v v = ∑ i : m, (v i)^2 := by
      simp [dotProduct, mul_comm]
      <;>
      congr <;>
      ext i <;>
      ring
    -- Substitute the sum of squares into the goal.
    rw [h₁]
    -- Use the fact that the sum of squares is non-negative.
    exact h_sum_nonneg
  
  exact h_main
