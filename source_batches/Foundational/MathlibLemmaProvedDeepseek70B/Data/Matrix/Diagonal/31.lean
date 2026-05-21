import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_scalar [Semiring α] (n : Type*) [Fintype n] [DecidableEq n] (a : α) :
    Matrix.diag (Matrix.scalar n a) = fun _ : n => a := by
  ext i
  -- By the definition of the scalar matrix, the diagonal element at position i is a.
  simp [Matrix.diag, Matrix.scalar, Fintype.card_fin, Nat.cast_ofNat]