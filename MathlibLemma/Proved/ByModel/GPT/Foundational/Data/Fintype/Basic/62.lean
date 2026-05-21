import Mathlib

lemma Finite.exists_injective_to_fin {α : Type*} [Finite α] :
    ∃ (n : ℕ) (f : α ↪ Fin n), True := by
  classical
  -- Obtain a `Fintype` instance from the `Finite` instance
  let _ := Fintype.ofFinite α
  -- Choose `n` to be the cardinality of `α`, and use the canonical equivalence
  refine ⟨Fintype.card α, (Fintype.equivFin α).toEmbedding, ?_⟩
  trivial