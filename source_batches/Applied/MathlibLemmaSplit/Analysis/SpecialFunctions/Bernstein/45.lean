import Mathlib

-- 46. A lemma on uniform equicontinuity of Bernstein approximations for fixed `f`
lemma bernsteinApproximation_equicontinuous
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f : C(I, E)) :
    Equicontinuous (fun n => (bernsteinApproximation n f : I → E)) := by
  sorry
