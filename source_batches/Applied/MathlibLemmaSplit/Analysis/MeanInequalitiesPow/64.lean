import Mathlib

lemma ENNReal.power_mean_tendsto_inf
    (w z : ι → ℝ≥0∞) (hs : s.Nonempty)
    (hw' : ∑ i ∈ s, w i = 1) :
    Tendsto (fun p : ℝ => (∑ i ∈ s, w i * z i ^ (-p)) ^ (-1 / p))
      atTop
      (𝓝 (s.inf' hs z)) := by
  sorry
