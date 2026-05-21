import Mathlib

lemma ODE_solution_unique_on_segment
    {v : ℝ → E → E} {K : ℝ≥0}
    {f g : ℝ → E} {a b : ℝ}
    (hv : ∀ t ∈ Icc a b, LipschitzWith K (v t))
    (hf : ∀ t ∈ Icc a b, HasDerivAt f (v t (f t)) t)
    (hg : ∀ t ∈ Icc a b, HasDerivAt g (v t (g t)) t)
    (ha : f a = g a) :
    EqOn f g (Icc a b) := by
  sorry
