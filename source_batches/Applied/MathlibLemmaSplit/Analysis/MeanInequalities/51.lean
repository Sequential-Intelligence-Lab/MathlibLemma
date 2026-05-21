import Mathlib


/-! 1. Variants / complements around AM-GM and Jensen-style results -/
theorem Real.geom_mean_le_arith_mean_weighted_map
    {ι κ : Type*}
    (s : Finset ι) (e : ι ↪ κ) (w : κ → ℝ) (z : κ → ℝ)
    (hw : ∀ i ∈ s.image e, 0 ≤ w i)
    (hwsum : ∑ i ∈ s.image e, w i = 1)
    (hz : ∀ i ∈ s.image e, 0 ≤ z i) :
    ∏ i ∈ s, z (e i) ^ w (e i)
      ≤ ∑ i ∈ s, w (e i) * z (e i) := by
  sorry
