import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Graph.card_loopSet_eq_zero_iff {G : Graph α β} (x : α)
    [Fintype (↥(G.loopSet x))] :
    Fintype.card (↥(G.loopSet x)) = 0 ↔
      G.loopSet x = (∅ : Set β) := by
  have h_main : Fintype.card (↥(G.loopSet x)) = 0 ↔ IsEmpty (↥(G.loopSet x)) := by
    rw [Fintype.card_eq_zero_iff]
    <;> simp [isEmpty_iff]
    <;> aesop
  
  have h_empty_iff : IsEmpty (↥(G.loopSet x)) ↔ G.loopSet x = (∅ : Set β) := by
    constructor
    · -- Prove that if IsEmpty (↥(G.loopSet x)), then G.loopSet x = ∅
      intro h
      apply Set.eq_empty_of_forall_not_mem
      intro y hy
      -- If there exists a y ∈ G.loopSet x, then ⟨y, hy⟩ is an element of ↥(G.loopSet x)
      have : (⟨y, hy⟩ : ↥(G.loopSet x)) = (⟨y, hy⟩ : ↥(G.loopSet x)) := rfl
      -- This contradicts the assumption that ↥(G.loopSet x) is empty
      have h₁ : Nonempty (↥(G.loopSet x)) := ⟨⟨y, hy⟩⟩
      have h₂ : IsEmpty (↥(G.loopSet x)) := h
      exact h₂.elim (h₁.some)
    · -- Prove that if G.loopSet x = ∅, then IsEmpty (↥(G.loopSet x))
      intro h
      -- If G.loopSet x = ∅, then there are no elements in G.loopSet x
      refine' ⟨fun ⟨y, hy⟩ => _⟩
      -- For any y : β, if y ∈ G.loopSet x, then y ∈ ∅, which is impossible
      rw [h] at hy
      exact Set.notMem_empty y hy
  
  have h_final : Fintype.card (↥(G.loopSet x)) = 0 ↔ G.loopSet x = (∅ : Set β) := by
    rw [h_main]
    rw [h_empty_iff]
  
  exact h_final