import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.real_symmetric_has_real_eigenvalue
    {A : Matrix n n ℝ} (hsym : Aᵀ = A) :
    ∃ μ : ℝ, Module.End.HasEigenvalue (Matrix.toLin' A) μ := by
  sorry
