import Mathlib


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set

lemma Graph.loopSet_eq_empty_iff {G : Graph α β} (x : α) :
    G.loopSet x = (∅ : Set β) ↔
      ∀ e, ¬ G.IsLoopAt e x := by
  -- unfold the definition of `loopSet`
  unfold Graph.loopSet
  -- reduce to the standard `Set.eq_empty_iff_forall_not_mem` lemma
  simpa using
    (Set.eq_empty_iff_forall_not_mem (s := {e : β | G.IsLoopAt e x}))
