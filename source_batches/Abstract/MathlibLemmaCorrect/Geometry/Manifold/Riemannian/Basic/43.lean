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
lemma pathELength_mono_of_subinterval
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    {γ : ℝ → M} {a b c d : ℝ}
    (hsub : Icc c d ⊆ Icc a b) :
    pathELength I γ c d ≤ pathELength I γ a b := by
  sorry
