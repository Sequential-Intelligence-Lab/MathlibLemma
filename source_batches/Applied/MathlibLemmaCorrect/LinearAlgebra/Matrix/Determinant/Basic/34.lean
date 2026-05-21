import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 35. Determinant of exponential of trace zero nilpotent is 1 over ℝ
lemma Matrix.det_realMatrixExp_of_nilpotent
    {n : Type*} [Fintype n] [DecidableEq n]
    (N : Matrix n n ℝ)
    (hN : IsNilpotent N) :
    (Matrix.exp N).det = 1 := by
  sorry
