import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Finset.exists_mem_eq_inf' [LinearOrder β] [OrderTop β]
    {s : Finset ι} (hs : s.Nonempty) (f : ι → β) :
    ∃ i ∈ s, s.inf f = f i := by
  sorry
