import Mathlib

variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set

lemma Graph.card_loopSet_eq_zero_iff {G : Graph α β} (x : α)
    [Fintype (↥(G.loopSet x))] :
    Fintype.card (↥(G.loopSet x)) = 0 ↔
      G.loopSet x = (∅ : Set β) := by
  constructor
  · -- → direction: card = 0 implies the set is empty
    intro hcard
    -- From card = 0, get IsEmpty for the subtype
    have hIsEmpty : IsEmpty (↥(G.loopSet x)) :=
      (Fintype.card_eq_zero_iff (α := ↥(G.loopSet x))).1 hcard
    -- Now show the underlying set is empty
    apply Set.eq_empty_iff_forall_not_mem.mpr
    intro b hb
    -- ⟨b, hb⟩ would be an element of the empty subtype
    exact hIsEmpty.false ⟨b, hb⟩
  · -- ← direction: set = empty implies card = 0
    intro hset
    -- Build IsEmpty for the subtype from the set being empty
    have hIsEmpty : IsEmpty (↥(G.loopSet x)) := by
      refine ⟨?_⟩
      intro a
      rcases a with ⟨b, hb⟩
      -- hb : b ∈ G.loopSet x, but G.loopSet x = ∅
      have : b ∈ (∅ : Set β) := by simpa [hset] using hb
      -- contradiction, since nothing is in ∅
      simpa using this
    -- From IsEmpty, get card = 0
    exact (Fintype.card_eq_zero_iff (α := ↥(G.loopSet x))).2 hIsEmpty
