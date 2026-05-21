import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.fromIter_isInvariant {α} [TopologicalSpace α]
    (g : α → α) (hg : Continuous g) (s : Set α)
    (hs : MapsTo g s s) :
    IsInvariant (Flow.fromIter (α:=α) hg) s := by
  sorry
