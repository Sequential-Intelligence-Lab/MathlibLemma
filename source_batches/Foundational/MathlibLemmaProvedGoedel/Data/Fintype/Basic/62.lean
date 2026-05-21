import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finite.exists_injective_to_fin {α : Type*} [Finite α] :
    ∃ (n : ℕ) (f : α ↪ Fin n), True := by
  have h_main : ∃ (n : ℕ) (f : α ↪ Fin n), True := by
    classical
    -- Step 1: Obtain the Fintype instance for α
    haveI : Fintype α := Fintype.ofFinite α
    -- Step 2: Let n be the cardinality of α
    let n : ℕ := Fintype.card α
    -- Step 3: Construct the equivalence between α and Fin n
    have e : α ≃ Fin n := Fintype.equivFin α
    -- Step 4: Convert the equivalence to an embedding (injective function)
    have f : α ↪ Fin n := e.toEmbedding
    -- Step 5: Conclude the existence of n and f
    refine' ⟨n, f, _⟩
    trivial
  exact h_main