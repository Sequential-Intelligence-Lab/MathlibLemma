import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Finset.sum_le_sum_erase_add
    [OrderedCancelAddCommMonoid β]
    {s : Finset ι} {f : ι → β} {i : ι} :
    ∑ j in s, f j ≤ ∑ j in s.erase i, f j + f i := by
  sorry

--------------------------------------------------------------------------------
-- Linear algebra: LinearMap, Module.End, eigenvalues/vectors
--------------------------------------------------------------------------------

variable [Semiring R] [AddCommMonoid M] [Module R M]
