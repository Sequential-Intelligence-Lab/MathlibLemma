import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set

lemma Graph.incidenceSet_eq_empty_iff {G : Graph α β} (x : α) :
    G.incidenceSet x = (∅ : Set β) ↔
      ∀ e, ¬ G.Inc e x := by
  constructor
  · -- → direction
    intro h e heInc
    -- From equality to empty set, get that no element is in the incidence set.
    have h' : ∀ e, e ∉ G.incidenceSet x := by
      simpa [Set.eq_empty_iff_forall_not_mem] using h
    -- But `heInc` says `e` is incident to `x`, so it's in `incidenceSet x`.
    have : e ∈ G.incidenceSet x := by
      simpa [Graph.incidenceSet] using heInc
    exact h' e this
  · -- ← direction
    intro h
    -- Show the incidence set is empty by showing no element belongs to it.
    apply Set.eq_empty_iff_forall_not_mem.mpr
    intro e heMem
    -- Membership in the incidence set gives incidence.
    have : G.Inc e x := by
      simpa [Graph.incidenceSet] using heMem
    -- But this contradicts the assumption `h`.
    exact (h e) this
