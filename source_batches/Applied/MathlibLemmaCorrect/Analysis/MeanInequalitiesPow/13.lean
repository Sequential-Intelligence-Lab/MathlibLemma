import Mathlib

lemma Real.power_mean_tendsto_geom_mean
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 < z i) :
    Tendsto (fun p : ℝ => (∑ i ∈ s, w i * z i ^ p) ^ (1 / p))
      (𝓝[≠] 0) (𝓝 (Real.exp (∑ i ∈ s, w i * Real.log (z i)))) := by
  sorry
