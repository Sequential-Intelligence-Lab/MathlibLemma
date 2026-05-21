import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_updateColumn_diag
    {α : Type _} {n : Type _} [DecidableEq n] [Zero α]
    (d : n → α) (i : n) :
    (Matrix.updateCol (Matrix.diagonal d) i (Pi.single i (d i))).diag = d := by
  ext j
  by_cases h : j = i
  · -- Case: j = i
    simp_all [Matrix.updateCol, Matrix.diagonal, Pi.single]
  · -- Case: j ≠ i
    simp_all [Matrix.updateCol, Matrix.diagonal, Pi.single]
    <;> aesop