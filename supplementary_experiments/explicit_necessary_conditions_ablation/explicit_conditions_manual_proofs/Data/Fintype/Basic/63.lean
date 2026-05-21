import Mathlib

lemma fresh_fintype_equivFin_of_card {α : Type _} [Fintype α] {n : ℕ}
    (h : Fintype.card α = n) : Nonempty (α ≃ Fin n) := by
  apply Fintype.card_eq.mp
  simpa using h
