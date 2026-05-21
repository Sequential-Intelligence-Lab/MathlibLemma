import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Finset.univ_filter_true {α : Type*} [Fintype α] :
    (Finset.univ.filter fun _ : α => True) = Finset.univ := by
  ext x
  simp [Finset.mem_filter, Finset.mem_univ]