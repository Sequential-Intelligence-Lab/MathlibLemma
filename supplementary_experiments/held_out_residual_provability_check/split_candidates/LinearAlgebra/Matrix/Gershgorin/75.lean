import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.det_eq_zero_of_col_linearDep
    {A : Matrix n n K}
    (h : ¬ LinearIndependent K (fun j : n => fun i : n => A i j)) :
    A.det = 0 := by
  sorry
