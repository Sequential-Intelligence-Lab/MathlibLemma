import Mathlib

lemma LinearMap.trace_blockId
    {R : Type*} [CommRing R]
    {m n : ℕ} :
    Matrix.trace (1 : Matrix (Fin (m + n)) (Fin (m + n)) R) =
      (m + n : R) := by
  -- The trace of the identity matrix is the cardinality of the index type,
  -- which here is `Fin (m + n)`, whose cardinal is `m + n`.
  simpa [Fintype.card_fin] using
    (Matrix.trace_one (ι := Fin (m + n)) (R := R))