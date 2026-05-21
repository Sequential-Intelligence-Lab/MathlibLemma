import Mathlib

lemma Finite.exists_injective_to_fin_fixed {α : Type*} [Fintype α] :
    ∃ (n : ℕ) (f : α ↪ Fin n), True := by
  classical
  exact ⟨Fintype.card α, (Fintype.equivFin α).toEmbedding, trivial⟩
