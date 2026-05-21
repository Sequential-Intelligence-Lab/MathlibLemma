import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Finite.exists_injective_to_fin {α : Type*} [Finite α] :
    ∃ (n : ℕ) (f : α ↪ Fin n), True := by
  have h1 : Fintype α := Fintype.ofFinite α
  refine ⟨Fintype.card α, Fintype.equivFin α |>.toEmbedding, by trivial⟩