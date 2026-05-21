import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma diag_scalar [Semiring α] (n : Type*) [Fintype n] [DecidableEq n] (a : α) :
    Matrix.diag (Matrix.scalar n a) = fun _ : n => a := by
  funext i
  simp only [Function.comp_apply, Matrix.diag_apply]
  simp [Matrix.scalar_apply, if_pos (show i = i by rfl)]