import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Finset.sup_le_sup_erase
    [LinearOrder β] [OrderBot β]
    {s : Finset ι} {f : ι → β} {i : ι} :
    s.sup f ≤ (s.erase i).sup f ⊔ f i := by
  sorry
