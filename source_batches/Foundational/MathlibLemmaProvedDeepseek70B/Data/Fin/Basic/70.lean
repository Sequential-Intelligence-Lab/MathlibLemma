import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.orderIso_cast_val {m n : ℕ} (h : m = n) (i : Fin m) :
    (Fin.castOrderIso h i).val = i.val := by
  -- Simplify the expression using the equality h to show that the casting does not alter the element.
  simp [h]