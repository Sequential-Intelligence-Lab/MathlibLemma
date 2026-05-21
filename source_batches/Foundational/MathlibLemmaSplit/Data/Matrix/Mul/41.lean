import Mathlib

lemma vecMulVec_scalar_right [Semiring α]
    (a : α) (w v : m → α) :
    Matrix.vecMulVec w (fun i => a * v i) =
      Matrix.vecMulVec w v * Matrix.diagonal (fun _ => a) := by
  sorry
