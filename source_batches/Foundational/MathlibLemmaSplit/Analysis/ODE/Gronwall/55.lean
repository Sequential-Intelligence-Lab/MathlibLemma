import Mathlib

lemma ODE_solution_unique_on_segment' 
    {v : ℝ → E → E} {K : ℝ≥0}
    {f g : ℝ → E} {a b : ℝ}
    (hv : ∀ t, LipschitzWith K (v t))
    (hf : DifferentiableOn ℝ f (Icc a b))
    (hg : DifferentiableOn ℝ g (Icc a b))
    (hf' : ∀ t ∈ Icc a b, deriv f t = v t (f t))
    (hg' : ∀ t ∈ Icc a b, deriv g t = v t (g t))
    (ha : f a = g a) :
    EqOn f g (Icc a b) := by
  sorry
