import Mathlib

lemma fresh_det_ne_zero_iff_linearIndependent_cols'
    {K n : Type*} [NormedField K] [Fintype n] [DecidableEq n]
    (A : Matrix n n K) :
    A.det ≠ 0 ↔
      LinearIndependent K (fun j : n => Matrix.mulVec A.transpose (Pi.single j (1 : K))) := by
  sorry