import Mathlib

variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set

lemma Graph.card_incidenceSet_eq_zero_iff {G : Graph α β} (x : α)
    [Fintype (↥(G.incidenceSet x))] :
    Fintype.card (↥(G.incidenceSet x)) = 0 ↔
      G.incidenceSet x = (∅ : Set β) := by
  constructor
  · -- If the cardinal is zero, the incidence set is empty.
    intro hcard
    apply Set.eq_empty_iff_forall_not_mem.mpr
    intro e he
    -- From membership, we get a positive cardinal.
    have hpos : 0 < Fintype.card ↥(G.incidenceSet x) :=
      Fintype.card_pos_iff.mpr ⟨⟨e, he⟩⟩
    -- Positive cardinal contradicts the assumption that card = 0.
    have hneq : Fintype.card ↥(G.incidenceSet x) ≠ 0 :=
      (Nat.pos_iff_ne_zero.mp hpos)
    exact hneq hcard
  · -- If the incidence set is empty, the cardinal is zero.
    intro hset
    classical
    by_contra hcardneq
    -- From nonzero card, we get a positive cardinal.
    have hpos : 0 < Fintype.card ↥(G.incidenceSet x) :=
      Nat.pos_of_ne_zero hcardneq
    -- Positive cardinal implies the subtype is nonempty.
    have hnonempty_sub : Nonempty ↥(G.incidenceSet x) :=
      Fintype.card_pos_iff.mp hpos
    rcases hnonempty_sub with ⟨e⟩
    -- But the underlying set is empty, contradiction.
    have : (e : β) ∈ (∅ : Set β) := by
      simpa [hset] using e.property
    simpa using this
