import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 53. Determinant of sum of commuting matrices is polynomial in determinant and trace
lemma Matrix.det_add_commuting
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (A B : Matrix n n R) (h : A ⬝ B = B ⬝ A) :
    ∃ p : R[X], Polynomial.eval₂ (algebraMap R R[X]) (Matrix.trace A) p =
      A.det + B.det := by
  sorry
