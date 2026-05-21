import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.diagonal_strictly_dominant_of_col
    {A : Matrix n n K}
    (h : ∀ k, ‖A k k‖ > ∑ i ∈ Finset.univ.erase k, ‖A i k‖) :
    ∀ k, A k k ≠ 0 := by
  sorry
