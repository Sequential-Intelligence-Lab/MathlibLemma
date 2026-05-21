import Mathlib

lemma Finite.exists_injective_to_fin {α : Type*} [Finite α] :
    ∃ (n : ℕ) (f : α ↪ Fin n), True := by
  classical
  obtain ⟨n, e⟩ := Finite.exists_equiv_fin α
  refine ⟨n, ?_, trivial⟩
  refine (Equiv.toEmbedding e).trans ?_
