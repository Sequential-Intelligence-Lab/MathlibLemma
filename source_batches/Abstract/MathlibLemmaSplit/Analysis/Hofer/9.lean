import Mathlib

/-- If a function on a metric space has the property that it is locally Lipschitz at every
point with a uniform local Lipschitz constant on a compact set, then it is globally Lipschitz
on that compact set. -/
lemma LipschitzOn_of_locally_LipschitzOn_compact
    {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    {f : X → Y} {K : ℝ} {s : Set X} (hs : IsCompact s)
    (hloc : ∀ x ∈ s, ∃ r > 0, ∀ {y z}, y ∈ s → z ∈ s → dist y x < r → dist z x < r →
        dist (f y) (f z) ≤ K * dist y z) :
    LipschitzOnWith K f s := by
  sorry
