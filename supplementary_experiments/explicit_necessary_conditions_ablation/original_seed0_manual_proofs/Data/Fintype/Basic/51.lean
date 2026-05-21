import Mathlib

lemma Fintype.eq_of_subsingleton_card {α : Type*} [Fintype α]
    (h : Fintype.card α = 1) :
    ∀ x y : α, x = y := by
  letI : Subsingleton α :=
    (Fintype.card_le_one_iff_subsingleton).mp (by omega)
  intro x y
  exact Subsingleton.elim x y
