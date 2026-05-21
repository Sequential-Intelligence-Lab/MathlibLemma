import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.arith_mean_le_arith_mean_of_le
    {ι : Type*} (s : Finset ι) (w : ι → ℝ) (x y : ι → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hwsum : ∑ i ∈ s, w i = 1)
    (hxy : ∀ i ∈ s, x i ≤ y i) :
    ∑ i ∈ s, w i * x i ≤ ∑ i ∈ s, w i * y i := by
  -- We use the fact that if each summand is ≤ the corresponding one,
  -- then the sum is ≤ the sum.
  refine Finset.sum_le_sum ?_
  intro i hi
  -- From the hypotheses, we know x i ≤ y i and 0 ≤ w i.
  have hxy' : x i ≤ y i := hxy i hi
  have hwi  : 0 ≤ w i := hw i hi
  -- Multiply the inequality x i ≤ y i by the nonnegative weight w i on the left.
  exact mul_le_mul_of_nonneg_left hxy' hwi
