import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.pow_mulVec_eigenvector
    {A : Matrix n n K} {μ : K} {v : n → K}
    (h : A.mulVec v = μ • v) (k : ℕ) :
    (A ^ k).mulVec v = μ^k • v := by
  sorry
