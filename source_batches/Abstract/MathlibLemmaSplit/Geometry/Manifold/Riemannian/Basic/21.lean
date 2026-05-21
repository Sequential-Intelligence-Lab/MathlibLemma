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
lemma riemannianEDist_vectorSpace_smul
    [InnerProductSpace ℝ E] (c : ℝ) (x y : E) :
    riemannianEDist 𝓘(ℝ, E) (c • x) (c • y) = (‖c‖₊ : ℝ≥0∞) * riemannianEDist 𝓘(ℝ, E) x y := by
  sorry
