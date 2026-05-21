import Mathlib

/-- Stability of Gromov-Hausdorff convergence under taking finite disjoint unions. -/
lemma GromovHausdorff.tendsto_sum
    {X₁ X₂ : ℕ → Type*} {Y₁ Y₂ : Type*}
    [∀ n, MetricSpace (X₁ n)] [∀ n, CompactSpace (X₁ n)] [∀ n, Nonempty (X₁ n)]
    [∀ n, MetricSpace (X₂ n)] [∀ n, CompactSpace (X₂ n)] [∀ n, Nonempty (X₂ n)]
    [MetricSpace Y₁] [CompactSpace Y₁] [Nonempty Y₁]
    [MetricSpace Y₂] [CompactSpace Y₂] [Nonempty Y₂]
    (h₁ : Filter.Tendsto (fun n => GromovHausdorff.ghDist (X₁ n) Y₁) Filter.atTop (𝓝 0))
    (h₂ : Filter.Tendsto (fun n => GromovHausdorff.ghDist (X₂ n) Y₂) Filter.atTop (𝓝 0)) :
    Filter.Tendsto (fun n =>
      GromovHausdorff.ghDist (Sum (X₁ n) (X₂ n)) (Sum Y₁ Y₂)) Filter.atTop (𝓝 0) := by
  sorry
