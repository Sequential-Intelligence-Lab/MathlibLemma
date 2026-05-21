import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set

lemma Graph.loopSet_eq_empty_iff {G : Graph α β} (x : α) :
    G.loopSet x = (∅ : Set β) ↔
      ∀ e, ¬ G.IsLoopAt e x := by
  constructor
  · intro h e he
    -- From IsLoopAt we get membership in loopSet,
    -- then rewrite with h to get a contradiction.
    have : e ∈ G.loopSet x := by
      -- membership in loopSet is exactly IsLoopAt
      simpa using he
    -- rewrite using the hypothesis that loopSet x is empty
    have : e ∈ (∅ : Set β) := by simpa [h] using this
    simpa using this
  · intro h
    -- Show two sets are equal by extensionality on elements
    ext e
    constructor
    · intro he
      -- turn membership into IsLoopAt
      have : G.IsLoopAt e x := by
        simpa using he
      -- contradiction with h e
      exact (h e) this
    · intro h_empty
      -- from empty set membership we get False, so no element is in loopSet
      exact (False.elim h_empty)