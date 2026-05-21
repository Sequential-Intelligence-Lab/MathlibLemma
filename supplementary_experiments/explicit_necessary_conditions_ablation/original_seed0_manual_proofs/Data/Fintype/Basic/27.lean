import Mathlib

lemma Fintype.card_prod_left {α β} [Fintype α] [Fintype (α × β)] [Nonempty β] [DecidableEq α] :
    Fintype.card α ≤ Fintype.card (α × β) := by
  classical
  let b : β := Classical.choice ‹Nonempty β›
  refine Fintype.card_le_of_injective (fun a : α => (a, b)) ?_
  intro a₁ a₂ h
  simpa using congrArg Prod.fst h
