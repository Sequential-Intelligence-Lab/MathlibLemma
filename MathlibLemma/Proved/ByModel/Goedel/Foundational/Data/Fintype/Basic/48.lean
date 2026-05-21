import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.univ_filter_false {α : Type*} [Fintype α] :
    (Finset.univ.filter fun _ : α => False) = ∅ := by
  have h_main : (Finset.univ.filter fun _ : α => False) = ∅ := by
    apply Finset.ext
    intro x
    simp [Finset.mem_filter, Finset.mem_univ]
    <;>
    (try tauto) <;>
    (try simp_all) <;>
    (try aesop)
  
  apply h_main