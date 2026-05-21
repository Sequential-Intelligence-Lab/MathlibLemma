import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 70. Determinant of row-major reshaped identity is 1
lemma Matrix.det_reshape_identity
    {R} [CommRing R]
    (m n : ℕ) :
    (Matrix.reindex (Equiv.fintypeProd (Fin m) (Fin n)) (Equiv.refl _)
      (1 : Matrix (Fin (m * n)) (Fin (m * n)) R)).det = 1 := by
  sorry
