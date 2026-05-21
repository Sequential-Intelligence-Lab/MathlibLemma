import Mathlib

lemma Real.mean_inequality_norm
    (w : ι → ℝ) (f : ι → ℝ → ℝ)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1) {p : ℝ} (hp1 : 1 ≤ p) :
    ‖∑ i ∈ s, w i • f i‖ ^ p ≤
      ∑ i ∈ s, w i * ‖f i‖ ^ p := by
  sorry
