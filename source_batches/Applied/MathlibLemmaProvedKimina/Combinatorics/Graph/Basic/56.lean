import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Set


variable {α β γ : Type*} {x y z u v w : α} {e f g : β}

open Set
lemma Graph.mem_loopSet_iff {G : Graph α β} {x : α} {e : β} :
    e ∈ G.loopSet x ↔ G.IsLoopAt e x := by
  sorry

theorem eq_of_forall_mem_iff (f g : α → β) :
    (∀ x, x ∈ s → f x = g x) → Set.restrict s f = Set.restrict s g := by
  intro h
  funext x
  simp only [Set.restrict_apply]
  have hx : x.val ∈ s := x.property
  specialize h (x.val) hx
  simpa using h