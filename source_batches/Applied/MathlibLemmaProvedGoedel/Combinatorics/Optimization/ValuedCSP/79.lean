import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fintype.card_sigma' (α : Type*) (β : α → Type*)
    [Fintype α] [∀ a, Fintype (β a)] :
    Fintype.card (Sigma β) = Finset.univ.sum (fun a : α => Fintype.card (β a)) := by
  have h_main : Fintype.card (Sigma β) = Finset.univ.sum (fun a : α => Fintype.card (β a)) := by
    -- Use the existing lemma `Fintype.card_sigma` which provides the exact equality.
    -- The right-hand side of `Fintype.card_sigma` is `∑ a : α, Fintype.card (β a)`,
    -- which is syntactic sugar for `Finset.univ.sum (fun a : α => Fintype.card (β a))`.
    rw [Fintype.card_sigma]
    <;> simp [Finset.sum_const]
    <;> rfl
  
  apply h_main