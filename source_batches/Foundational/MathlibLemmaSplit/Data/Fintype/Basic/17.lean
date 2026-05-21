import Mathlib

lemma Fintype.card_subtype_eq {α : Type*} [Fintype α] (s : Set α) [DecidablePred s] :
    Fintype.card {x // s x} = (Finset.univ.filter (fun a : α => s a)).card := by
  sorry
