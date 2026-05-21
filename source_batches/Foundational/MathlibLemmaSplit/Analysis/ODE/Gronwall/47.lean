import Mathlib

lemma ODE_solution_stable_under_small_perturbation
    {v : ℝ → E → E} {K : ℝ≥0}
    {f g f' g' : ℝ → E} {a b : ℝ} {ε δ : ℝ}
    (hv : ∀ t, LipschitzWith K (v t))
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ t ∈ Ico a b, HasDerivWithinAt f (f' t) (Ici t) t)
    (hg : ContinuousOn g (Icc a b))
    (hg' : ∀ t ∈ Ico a b, HasDerivWithinAt g (g' t) (Ici t) t)
    (f_bound : ∀ t ∈ Ico a b, dist (f' t) (v t (f t)) ≤ ε)
    (g_bound : ∀ t ∈ Ico a b, dist (g' t) (v t (g t)) ≤ ε)
    (h0 : dist (f a) (g a) ≤ δ) :
    ∀ t ∈ Icc a b, dist (f t) (g t) ≤ gronwallBound δ K (2 * ε) (t - a) := by
  sorry
