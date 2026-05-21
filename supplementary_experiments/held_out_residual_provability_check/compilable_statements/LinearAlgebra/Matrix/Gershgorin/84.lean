import Mathlib

lemma Matrix.eigenvector_mem_kernel_sub_mul
    {K n : Type*} [NormedField K] [Fintype n] [DecidableEq n]
    {A : Matrix n n K} {μ : K} {v : n → K}
    (hv : v ≠ 0) (h : A.mulVec v = μ • v) :
    v ∈ LinearMap.ker ((Matrix.toLin' A) - μ • LinearMap.id) := by
  sorry