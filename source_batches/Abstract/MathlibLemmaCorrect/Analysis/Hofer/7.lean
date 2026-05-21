import Mathlib

/-- If two sequences in a metric space converge, then the distance between the terms
converges to the distance between the limits. -/
lemma tendsto_dist_of_tendsto {X : Type*} [MetricSpace X]
    {u v : ℕ → X} {x y : X}
    (hu : Tendsto u atTop (𝓝 x)) (hv : Tendsto v atTop (𝓝 y)) :
    Tendsto (fun n => dist (u n) (v n)) atTop (𝓝 (dist x y)) := by
  sorry
