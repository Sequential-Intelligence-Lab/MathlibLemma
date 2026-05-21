import Mathlib

lemma LinearMap.trace_blockId
    {R : Type*} [CommRing R]
    {m n : ℕ} :
    (Matrix.blockDiagonal ![(1 : Matrix (Fin m) (Fin m) R),
                             (1 : Matrix (Fin n) (Fin n) R)]).trace =
      (m + n : R) := by
  sorry
