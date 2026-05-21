import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 25. Determinant of companion matrix equals constant term up to sign
lemma Matrix.det_companion
    {R} [CommRing R]
    (f : R[X]) (hn0 : f.natDegree ≠ 0) :
    (Matrix.companion f).det =
      (-1 : R) ^ f.natDegree * f.coeff 0 := by
  sorry
