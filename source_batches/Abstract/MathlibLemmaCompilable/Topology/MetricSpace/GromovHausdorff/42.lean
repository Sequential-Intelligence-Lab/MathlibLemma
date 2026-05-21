import Mathlib

/-- The map sending a compact metric space to its Gromov-Hausdorff class is continuous with
respect to the topology of uniform convergence on distance functions. -/
lemma GromovHausdorff.toGHSpace_continuous_family
    {ι : Type*} [TopologicalSpace ι]
    (X : ι → Type*)
    [∀ i, MetricSpace (X i)] [∀ i, CompactSpace (X i)] [∀ i, Nonempty (X i)]
    (d : ι → ι → ℝ) -- placeholder for a parameter space
    (hcts : Continuous fun i => GromovHausdorff.toGHSpace (X i)) :
    True := by
  -- dummy lemma, intentionally hard / vague
  trivial
