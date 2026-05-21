import Mathlib

open Metric
open scoped RealInnerProductSpace

lemma EuclideanSpace.sphere_zero_eq_inner
    {n : Type*} [Fintype n]
    (r : ℝ) (hr : 0 ≤ r) :
    sphere (0 : EuclideanSpace ℝ n) r =
      {x : EuclideanSpace ℝ n | inner ℝ x x = r ^ 2} := by
  ext x
  constructor
  · -- → direction: from sphere membership to inner = r^2
    intro hx
    -- From membership in the sphere, get ‖x‖ = r
    have hx' : ‖x‖ = r := by
      simpa [Metric.sphere, dist_eq_norm] using hx
    -- Convert to the desired inner product equality
    calc
      inner ℝ x x = ‖x‖ ^ 2 := by
        -- real_inner_self_eq_norm_sq : inner ℝ x x = ‖x‖^2
        simpa using (real_inner_self_eq_norm_sq (x))
      _ = r ^ 2 := by
        simpa [hx']
  · -- ← direction: from inner = r^2 to sphere membership
    intro hx
    -- Rewrite the hypothesis as an equality of squared norms
    have hsq : ‖x‖ ^ 2 = r ^ 2 := by
      simpa [real_inner_self_eq_norm_sq] using hx
    -- Use equality of squares plus nonnegativity to get ‖x‖ = r
    have hnorm : ‖x‖ = r := by
      rcases (sq_eq_sq_iff_eq_or_eq_neg).mp hsq with h | h
      · -- case ‖x‖ = r
        exact h
      · -- case ‖x‖ = -r; use nonnegativity to deduce r = 0, hence ‖x‖ = r
        have hneg : 0 ≤ -r := by
          have hn : 0 ≤ ‖x‖ := norm_nonneg x
          simpa [h] using hn
        have hle : r ≤ 0 := by
          -- from 0 ≤ -r, use neg_nonneg : 0 ≤ -a ↔ a ≤ 0
          simpa [neg_nonneg] using hneg
        have hr0 : r = 0 := le_antisymm hle hr
        have : ‖x‖ = 0 := by simpa [hr0] using h
        simpa [hr0] using this
    -- Translate back to distance, hence to sphere membership
    have hdist : dist x (0 : EuclideanSpace ℝ n) = r := by
      simpa [dist_eq_norm] using hnorm
    simpa [Metric.sphere] using hdist