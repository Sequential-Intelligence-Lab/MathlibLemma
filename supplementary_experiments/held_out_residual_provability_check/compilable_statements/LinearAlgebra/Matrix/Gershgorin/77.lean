import Mathlib

lemma Matrix.pow_mulVec_eigenvector
    {K : Type*} [NormedField K]
    {n : Type*} [Fintype n] [DecidableEq n]
    {A : Matrix n n K} {μ : K} {v : n → K}
    (h : A.mulVec v = μ • v) (k : ℕ) :
    (A ^ k).mulVec v = μ^k • v := by
  sorry