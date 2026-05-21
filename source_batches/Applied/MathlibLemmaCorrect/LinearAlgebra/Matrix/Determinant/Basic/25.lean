import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 26. Determinant of Vandermonde matrix
lemma Matrix.det_vandermonde {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n] [LinearOrderedRing R]
    (f : n → R) :
    (Matrix.vandermonde f).det =
      ∏ i, ∏ (h : {j : n // j < i}), (f i - f h.1) := by
  sorry
