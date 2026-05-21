import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 74. Determinant of circulant matrix in terms of roots of unity
lemma Matrix.det_circulant
    {R} [CommRing R]
    {n : ℕ}
    (v : Fin n → R) :
    (Matrix.circulant v).det =
      ∏ k : Fin n, (∑ i : Fin n, v i * (Complex.exp (2 * Real.pi * (i.1 * k.1 / n)))) := by
  sorry
