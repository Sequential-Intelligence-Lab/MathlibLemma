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
lemma pathELength_reparam_monotone
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    {γ : ℝ → M} {φ : ℝ → ℝ} {a b : ℝ}
    (hφ : StrictMono φ)
    (hγ : ContMDiffOn I I 1 γ (φ '' Icc a b)) :
    pathELength I (γ ∘ φ) a b ≤ pathELength I γ (φ a) (φ b) := by
  sorry
