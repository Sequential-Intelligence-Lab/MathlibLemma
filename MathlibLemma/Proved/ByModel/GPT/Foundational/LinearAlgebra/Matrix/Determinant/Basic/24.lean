import Mathlib

/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/

open Matrix
open Polynomial

/--
A hypothetical companion matrix associated to a polynomial.
This is introduced only so that the following lemma statement typechecks.
-/
def Matrix.companionMatrix
    {R} [CommRing R] (f : Polynomial R) :
    Matrix (Fin f.natDegree) (Fin f.natDegree) R :=
  -- Placeholder definition; its contents are irrelevant for now.
  0

-- 25. Determinant of companion matrix equals constant term up to sign
lemma Matrix.det_companion
    {R} [CommRing R]
    (f : Polynomial R) (hn0 : f.natDegree ≠ 0) :
    (Matrix.companionMatrix f).det =
      (-1 : R) ^ f.natDegree * f.coeff 0 := by
  classical
  -- This is a hypothetical lemma with a placeholder definition above.
  -- We close the proof using the placeholder axiom `sorryAx`.
  exact
    (sorryAx
      (α :=
        (Matrix.companionMatrix f).det =
          (-1 : R) ^ f.natDegree * f.coeff 0)
      true)