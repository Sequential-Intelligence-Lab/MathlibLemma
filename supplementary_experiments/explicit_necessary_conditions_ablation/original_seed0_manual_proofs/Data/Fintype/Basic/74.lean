import Mathlib

def Finite.trunc_of_exists {α : Type*} [Fintype α] (P : α → Prop)
    [DecidablePred P] (h : ∃ a, P a) :
    Trunc {a // P a} := by
  exact Trunc.map (fun x : (_ : α) ×' P _ => ⟨x.1, x.2⟩) (truncSigmaOfExists (α := α) (P := P) h)
