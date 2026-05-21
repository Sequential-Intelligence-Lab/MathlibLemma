import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma diag_updateRow_diag
    {α n} [Zero α] [DecidableEq n] [Inhabited n]
    (d : n → α) (i : n) :
    Matrix.diag ((Matrix.diagonal d).updateRow i (Pi.single i (d i))) = d := by
  have h1 : ∀ j : n, Matrix.diag ((Matrix.diagonal d).updateRow i (Pi.single i (d i))) j = d j := by
    intro j
    by_cases h : j = i
    · -- Case j = i
      rw [h]
      simp [Matrix.diag_apply, Matrix.updateRow_apply, Matrix.diagonal_apply, Pi.single]
    · -- Case j ≠ i
      simp [Matrix.diag_apply, Matrix.updateRow_apply, Matrix.diagonal_apply, Pi.single, h]
  funext j
  exact h1 j