import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.isDiagonal_of_zero_offDiag
    {A : Matrix n n K}
    (h : ∀ i j, i ≠ j → A i j = 0) :
    ∀ i j, i ≠ j → A i j = 0 := by
  sorry
