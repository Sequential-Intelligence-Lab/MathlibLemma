import Mathlib

-- 60. A lemma: limit of Bernstein approximation equals value at boundary 0
lemma bernsteinApproximation_limit_at_zero
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f : C(I, E)) :
    Tendsto (fun n : ℕ => bernsteinApproximation n f 0) atTop (𝓝 (f 0)) := by
  sorry
