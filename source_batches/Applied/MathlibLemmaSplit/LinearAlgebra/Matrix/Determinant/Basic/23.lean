import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 24. Determinant of companion matrix of monic polynomial is ±1
lemma Matrix.det_companion_monic
    {R} [CommRing R]
    {n : ℕ}
    (f : R[X]) (hf : f.Monic) (hdeg : f.natDegree = n + 1) :
    (Matrix.companion f).det = (-1 : R) ^ (n + 1) := by
  sorry
