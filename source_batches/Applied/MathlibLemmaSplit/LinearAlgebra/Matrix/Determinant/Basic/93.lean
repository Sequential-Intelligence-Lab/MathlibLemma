import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 94. Determinant of upper Hessenberg matrix as certain recurrence
lemma Matrix.det_upperHessenberg_recurrence
    {R} [CommRing R]
    {n : ℕ}
    (A : Matrix (Fin (n+1)) (Fin (n+1)) R)
    (hA : ∀ i j, (i > j + 1) → A i j = 0) :
    A.det =
      A (Fin.last _) (Fin.last _) *
        (A.submatrix (Fin.succ) (Fin.succ)).det -
      ∑ i, A (Fin.last _) i *
        (A.submatrix (fun j => j) (fun k => ?m)).det := by
  sorry
