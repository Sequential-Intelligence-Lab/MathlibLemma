import Mathlib

-- 92. A lemma about uniform approximation of continuous maps into metric spaces via Bernstein kernels
lemma bernsteinApproximation_metric_target
    {E : Type*} [MetricSpace E]
    (f : I → E) (hf : Continuous f) :
    ∃ F : ℕ → I → E, True := by
  -- placeholder: a generalization
  sorry
