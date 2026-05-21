import Mathlib

-- 61. A lemma: same at boundary 1
lemma bernsteinApproximation_limit_at_one
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f : C(I, E)) :
    Tendsto (fun n : ℕ => bernsteinApproximation n f 1) atTop (𝓝 (f 1)) := by
  sorry
