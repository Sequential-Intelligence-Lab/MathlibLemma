import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]


theorem Fintype.card_sigma' (α : Type*) (β : α → Type*)
    [Fintype α] [∀ a, Fintype (β a)] :
    Fintype.card (Sigma β) = Finset.univ.sum fun a : α => Fintype.card (β a) := by 
  have h1 : Fintype.card (Sigma β) = Finset.card (Finset.univ : Finset (Sigma β)) := by 
    simp
  rw [h1]
  have h2 : ∀ a : α, Fintype.card (β a) = Finset.card (Finset.univ : Finset (β a)) := by
    intro a
    simp
  rw [Finset.sum_congr rfl (fun a _ => h2 a)]
  simp [Finset.card_sigma]