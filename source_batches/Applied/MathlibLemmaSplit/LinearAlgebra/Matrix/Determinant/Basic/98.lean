import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 99. Determinant of reflection matrix across line in ℝ² is -1
lemma Matrix.det_reflection2D (θ : ℝ) :
    (Matrix.of fun i j : Fin 2 =>
      if i = j then if i = 0 then Real.cos (2*θ) else Real.cos (2*θ)
      else if i = 0 ∧ j = 1 then Real.sin (2*θ) else -Real.sin (2*θ)
      : Matrix (Fin 2) (Fin 2) ℝ).det = -1 := by
  sorry
