import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Fin.cases_succ {n} (a : α) (f : Fin n → α) :
    (fun i : Fin (n+1) => if h : i.val = 0 then a else f ⟨i.val - 1, by
      have : i.val ≠ 0 := by
        sorry
      sorry⟩) = fun i => by
    sorry
