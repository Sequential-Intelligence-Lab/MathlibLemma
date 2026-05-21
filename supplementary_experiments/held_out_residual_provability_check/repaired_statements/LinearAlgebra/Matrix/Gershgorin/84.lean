import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.eigenvector_mem_kernel_sub_mul
    {A : Matrix n n K} {μ : K} {v : n → K}
    (hv : v ≠ 0) (h : A.mulVec v = μ • v) :
    v ∈ LinearMap.ker ((Matrix.toLin' A) - μ • LinearMap.id) := by
  sorry
