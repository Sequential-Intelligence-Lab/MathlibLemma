import Mathlib

lemma Finite.trunc_of_exists {α : Type*} [Finite α] (P : α → Prop)
    [DecidablePred P] (h : ∃ a, P a) :
    Trunc {a // P a} := by
  classical
  have := truncSigmaOfExists (α := α) (P := P) h
  refine this.bind ?_
  intro x
  refine Trunc.mk ⟨x.1, x.2⟩
