import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat
open Matrix

lemma diag_updateColumn_diag
    {α : Type _} {n : Type _} [DecidableEq n] [Zero α]
    (d : n → α) (i : n) :
    (Matrix.updateCol (Matrix.diagonal d) i (Pi.single i (d i))).diag = d := by
  funext j
  by_cases h : j = i
  · -- if j = i
    rw [h]
    simp [Matrix.diag, Matrix.updateCol, Matrix.diagonal, Pi.single, h]
  · -- if j ≠ i
    simp [Matrix.diag, Matrix.updateCol, Matrix.diagonal, h, Pi.single]
