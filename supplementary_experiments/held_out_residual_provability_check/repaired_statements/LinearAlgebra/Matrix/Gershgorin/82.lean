import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.pos_def_of_diag_dominant_symm
    {A : Matrix n n ℝ}
    (hsym : Aᵀ = A)
    (hpos : ∀ i, 0 < A i i)
    (hdom : ∀ i, ∑ j ∈ Finset.univ.erase i, |A i j| < A i i) :
    True := by
  sorry
