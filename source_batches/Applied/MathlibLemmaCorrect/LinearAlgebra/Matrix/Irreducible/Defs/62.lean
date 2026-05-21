import Mathlib

/-- For a nonnegative primitive matrix, the spectral radius is the limit of the root of the norm
of powers. -/
lemma Matrix.IsPrimitive.tendsto_root_norm_pow_spectralRadius
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n] [NormedRing (Matrix n n ℝ)]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    Tendsto (fun k : ℕ => ∥A ^ k∥ ^ (1 / (k + 1 : ℝ))) atTop
      (𝓝 (Matrix.spectralRadius A)) := by
  sorry
