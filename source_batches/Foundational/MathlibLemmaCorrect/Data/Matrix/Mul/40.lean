import Mathlib

lemma vecMulVec_scalar [Semiring α]
    (a : α) (w v : m → α) :
    Matrix.vecMulVec (fun i => a * w i) v =
      Matrix.diagonal (fun _ => a) * Matrix.vecMulVec w v := by
  sorry
