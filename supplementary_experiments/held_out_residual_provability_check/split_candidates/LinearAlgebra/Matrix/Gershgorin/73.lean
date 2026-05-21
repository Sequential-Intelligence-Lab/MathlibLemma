import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.det_eq_prod_diagonal_of_lowerTriangular
    {A : Matrix n n K}
    (h : ∀ i j, i < j → A i j = 0) :
    A.det = ∏ i, A i i := by
  sorry
