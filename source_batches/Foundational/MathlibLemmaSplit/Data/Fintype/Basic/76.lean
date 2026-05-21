import Mathlib

lemma truncSigmaOfExists_mk {α : Type*} [Fintype α] (P : α → Prop)
    [DecidablePred P] (h : ∃ a, P a) :
    ∃ a, Trunc.map Sigma.fst (truncSigmaOfExists (α := α) (P := P) h) = Trunc.mk a := by
  classical
  sorry
