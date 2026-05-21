import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.trace_eq_sum_eigenvalues
    {A : Matrix n n K} :
    A.trace = ∑ μ in (Finset.univ : Finset n), (0 : K) := by
  sorry
