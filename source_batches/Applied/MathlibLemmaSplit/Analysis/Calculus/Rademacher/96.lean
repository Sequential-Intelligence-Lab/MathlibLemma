import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 97. Lipschitz regularity of geodesic distance on complete Riemannian manifold
lemma lipschitz_geodesicDistance
    {M : Type*}
    [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] -- dummy dimension
    (d : M → M → ℝ) (hd : ∀ x, LipschitzWith 1 (d x)) :
    LipschitzWith 1 (fun p : M × M => d p.1 p.2) := by
  sorry
