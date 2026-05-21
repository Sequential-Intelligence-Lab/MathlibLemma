import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.eigenvalue_of_mem_ker_sub_mul
    {A : Matrix n n K} {μ : K} {v : n → K}
    (hv : v ≠ 0)
    (hvker : v ∈ LinearMap.ker ((Matrix.toLin' A) - μ • LinearMap.id)) :
    Module.End.HasEigenvalue (Matrix.toLin' A) μ := by
  sorry
