import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 49. Determinant of polynomial companion matrix equals ± constant term
lemma Matrix.det_companion_pow
    {R} [CommRing R]
    (f : R[X]) (k : ℕ) :
    (Matrix.companion (f ^ k)).det =
      ((Matrix.companion f).det) ^ k := by
  sorry
