import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Finset.exists_mem_eq_sup_on_univ
    [Fintype ι] [DecidableEq ι] [LinearOrder β] [OrderBot β]
    (f : ι → β) :
    ∃ i, (Finset.univ.sup f) = f i := by
  sorry
