import Mathlib

lemma Finite.fintype_subtype {α : Type*} [Finite α] (p : α → Prop) [DecidablePred p] :
    Fintype {x // p x} := by
  classical
  exact (nonempty_fintype {x // p x}).some
