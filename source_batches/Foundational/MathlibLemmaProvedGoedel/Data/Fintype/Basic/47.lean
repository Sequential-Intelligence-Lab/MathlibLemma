import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.univ_filter_true {α : Type*} [Fintype α] :
    (Finset.univ.filter fun _ : α => True) = Finset.univ := by
  have h_main : (Finset.univ.filter fun _ : α => True) = Finset.univ := by
    apply Finset.ext
    intro x
    simp [Finset.mem_filter]
    <;> tauto
  
  apply h_main