import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.fixedPoints_inter
    [Monoid M] [MulAction M α] (s t : Set α)
    (hs : s ⊆ MulAction.fixedPoints M α)
    (ht : t ⊆ MulAction.fixedPoints M α) :
    s ∩ t ⊆ MulAction.fixedPoints M α := by
  intro x hx
  -- `hx : x ∈ s ∩ t`, so `hx.1 : x ∈ s`
  -- Use `hs` to conclude `x ∈ fixedPoints`
  exact hs hx.1
