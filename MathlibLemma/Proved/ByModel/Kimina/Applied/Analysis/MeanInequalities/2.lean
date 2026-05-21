import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.arith_mean_le_arith_mean_of_le
    {ι : Type*} (s : Finset ι) (w : ι → ℝ) (x y : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hxy : ∀ i ∈ s, x i ≤ y i) :
    ∑ i ∈ s, w i * x i ≤ ∑ i ∈ s, w i * y i := by
  have h1 : ∀ i : ι, i ∈ s → w i * x i ≤ w i * y i := by
    intro i hi
    have hx2 : x i ≤ y i := hxy i hi
    have hw2 : 0 ≤ w i := hw i hi
    have h3 : w i * x i ≤ w i * y i := by
      apply mul_le_mul_of_nonneg_left
      linarith
      all_goals try linarith
    exact h3
  apply Finset.sum_le_sum
  intro i hi
  specialize h1 i hi
  linarith