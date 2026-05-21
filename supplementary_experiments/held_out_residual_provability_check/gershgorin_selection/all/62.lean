import Mathlib

lemma Matrix_det_ne_zero_iff_linearIndependent_rows_fixed_final
    {n : Type*} {K : Type*}
    [Fintype n] [DecidableEq n] [Field K] :
    ∀ {A : Matrix n n K},
      A.det ≠ 0 ↔
        LinearIndependent K (fun i : n =>
          fun j : n => A j i) := by
  intro A
  sorry