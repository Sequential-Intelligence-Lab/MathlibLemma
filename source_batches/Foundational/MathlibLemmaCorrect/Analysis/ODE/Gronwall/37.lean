import Mathlib

lemma dist_le_of_approx_trajectories_ODE_interval_symmetric
    {v : ℝ → E → E} {s : ℝ → Set E} {K : ℝ≥0}
    {f g f' g' : ℝ → E} {a b : ℝ} {εf εg δ : ℝ}
    (hv : ∀ t ∈ Icc a b, LipschitzOnWith K (v t) (s t))
    (hf : ContinuousOn f (Icc a b))
    (hf' : ∀ t ∈ Icc a b, HasDerivAt f (f' t) t)
    (f_bound : ∀ t ∈ Icc a b, dist (f' t) (v t (f t)) ≤ εf)
    (hfs : ∀ t ∈ Icc a b, f t ∈ s t)
    (hg : ContinuousOn g (Icc a b))
    (hg' : ∀ t ∈ Icc a b, HasDerivAt g (g' t) t)
    (g_bound : ∀ t ∈ Icc a b, dist (g' t) (v t (g t)) ≤ εg)
    (hgs : ∀ t ∈ Icc a b, g t ∈ s t)
    (ha : dist (f a) (g a) ≤ δ) :
    ∀ t ∈ Icc a b, dist (f t) (g t) ≤ gronwallBound δ K (εf + εg) (t - a) := by
  sorry
