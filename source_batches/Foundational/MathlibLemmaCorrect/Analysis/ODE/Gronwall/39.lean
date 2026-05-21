import Mathlib

lemma dist_le_of_trajectories_ODE_symm
    {v : ℝ → E → E} {K : ℝ≥0}
    {f g : ℝ → E} {a b : ℝ} {δ : ℝ}
    (hv : ∀ t, LipschitzWith K (v t))
    (hf : ∀ t ∈ Icc a b, HasDerivAt f (v t (f t)) t)
    (hg : ∀ t ∈ Icc a b, HasDerivAt g (v t (g t)) t)
    (ha : dist (f a) (g a) ≤ δ) :
    ∀ t ∈ Icc a b, dist (f t) (g t) ≤ δ * exp (K * (t - a)) := by
  sorry
