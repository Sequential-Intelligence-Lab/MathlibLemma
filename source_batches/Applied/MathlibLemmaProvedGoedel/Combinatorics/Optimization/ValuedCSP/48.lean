import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Multiset.map_comp (f : β → γ) (g : α → β) (s : Multiset α) :
    s.map (fun x => f (g x)) = (s.map g).map f := by
  have h_main : (s.map g).map f = s.map (fun x => f (g x)) := by
    rw [Multiset.map_map]
    <;> simp [Function.comp]
    <;>
    rfl
  
  have h_final : s.map (fun x => f (g x)) = (s.map g).map f := by
    rw [h_main.symm]
    <;>
    rfl
  
  apply h_final