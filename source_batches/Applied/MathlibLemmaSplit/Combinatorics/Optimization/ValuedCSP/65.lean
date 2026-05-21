import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Fin.succ_above_castSucc {n} (i : Fin (n+1)) :
    Fin.succAbove (Fin.castSucc i) = Fin.castSucc (Fin.succAbove i) := by
  sorry

/-! ### Big operators and order interaction -/
