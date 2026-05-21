import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Matrix.eigenvalues_conj_eq
    {A B : Matrix n n K} {P : Matrix n n K}
    (hP : IsUnit P.det)
    (h : B = P⁻¹ ⬝ A ⬝ P) :
    spectrum K (Matrix.toLin' A) = spectrum K (Matrix.toLin' B) := by
  sorry
