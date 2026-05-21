import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Real.arith_mean_le_arith_mean_of_le
    {ι : Type*} (s : Finset ι) (w : ι → ℝ) (x y : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hxy : ∀ i ∈ s, x i ≤ y i) :
    ∑ i ∈ s, w i * x i ≤ ∑ i ∈ s, w i * y i := by
  have h_pointwise : ∀ i ∈ s, w i * x i ≤ w i * y i := by
    intro i hi
    have h₁ : x i ≤ y i := hxy i hi
    have h₂ : 0 ≤ w i := hw i hi
    -- Multiply both sides of the inequality by the non-negative weight w i
    have h₃ : w i * x i ≤ w i * y i := by
      -- Use the fact that multiplying by a non-negative number preserves the inequality
      nlinarith
    exact h₃
  
  have h_sum : ∑ i ∈ s, w i * x i ≤ ∑ i ∈ s, w i * y i := by
    -- Use the fact that the sum of the left-hand sides is less than or equal to the sum of the right-hand sides
    apply Finset.sum_le_sum
    intro i hi
    -- For each i in s, we have the pointwise inequality w i * x i ≤ w i * y i
    exact h_pointwise i hi
  
  exact h_sum