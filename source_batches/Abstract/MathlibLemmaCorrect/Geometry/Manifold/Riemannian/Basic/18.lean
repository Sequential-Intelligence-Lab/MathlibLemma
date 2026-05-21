import Mathlib


variable
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
  {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
  {H : Type*} [TopologicalSpace H]
  {M : Type*} [TopologicalSpace M]
  {I : ModelWithCorners ℝ E H}
  {J : ModelWithCorners ℝ F H}
  {x y z : M}

/-! ### Riemannian distance and basic properties -/
lemma riemannianEDist_vectorSpace_eq_edist_on_line
    [InnerProductSpace ℝ E]
    (x y : E) :
    riemannianEDist 𝓘(ℝ, E) x y =
      pathELength 𝓘(ℝ, E) (ContinuousAffineMap.lineMap (R := ℝ) x y) 0 1 := by
  sorry
