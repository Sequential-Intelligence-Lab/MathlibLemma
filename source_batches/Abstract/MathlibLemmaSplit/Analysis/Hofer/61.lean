import Mathlib

/-- If a sequence in a metric space is Cauchy and has a unique cluster point, it converges
to that point. -/
lemma CauchySeq.tendsto_of_uniqueClusterPt
    {X : Type*} [MetricSpace X]
    {u : ℕ → X} (hc : CauchySeq u) {x : X}
    (huniq : {y | y ∈ closure (Set.range u)} = {x}) :
    Tendsto u atTop (𝓝 x) := by
  sorry
