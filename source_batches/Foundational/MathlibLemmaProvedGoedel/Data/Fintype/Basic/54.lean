import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fintype.card_psigma {α : Type*} (β : α → Type*) [Fintype α]
    [∀ a, Fintype (β a)] :
    Fintype.card (Sigma β) = ∑ a : α, Fintype.card (β a) := by
  have h_main : Fintype.card (Sigma β) = ∑ a : α, Fintype.card (β a) := by
    apply Fintype.card_sigma
    <;>
    (try infer_instance) <;>
    (try assumption) <;>
    (try simp_all)
  
  apply h_main