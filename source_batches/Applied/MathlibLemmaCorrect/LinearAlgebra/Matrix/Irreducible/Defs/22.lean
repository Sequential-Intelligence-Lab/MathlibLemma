import Mathlib

/-- For a primitive nonnegative matrix over `ℝ`, the spectral radius is a simple eigenvalue. -/
lemma Matrix.IsPrimitive.spectralRadius_simple
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (hA_nonneg : ∀ i j, 0 ≤ A i j) :
    Module.rank ℝ (LinearMap.eigenspace A.toLinearMap (Matrix.spectralRadius A)) = 1 := by
  sorry
