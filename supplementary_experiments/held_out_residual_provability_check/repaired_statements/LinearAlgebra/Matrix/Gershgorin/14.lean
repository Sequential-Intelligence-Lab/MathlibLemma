import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Finset.sup_le_iff' [LinearOrder β] [OrderBot β]
    {s : Finset ι} {f : ι → β} {b : β} :
    s.sup f ≤ b ↔ ∀ i ∈ s, f i ≤ b := by
  sorry
