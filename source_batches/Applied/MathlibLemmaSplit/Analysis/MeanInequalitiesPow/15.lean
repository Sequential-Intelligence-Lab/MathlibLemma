import Mathlib

lemma Real.power_mean_tendsto_min
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hs : s.Nonempty)
    (hz : ∀ i ∈ s, 0 ≤ z i) :
    Tendsto (fun p : ℝ => (∑ i ∈ s, w i * z i ^ (-p)) ^ (-1 / p))
      atTop
      (𝓝 (s.inf' hs fun i => z i)) := by
  sorry
