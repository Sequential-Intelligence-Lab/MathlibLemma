import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Finset.sum_abs_le_of_nonneg
    {R : Type*} [LinearOrderedRing R]
    {s : Finset ι} {f : ι → R}
    (hf : ∀ i ∈ s, 0 ≤ f i) :
    ∑ i in s, |f i| = ∑ i in s, f i := by
  sorry
