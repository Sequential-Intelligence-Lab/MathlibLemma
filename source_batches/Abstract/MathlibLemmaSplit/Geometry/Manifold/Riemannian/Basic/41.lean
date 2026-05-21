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
lemma pathELength_extChartAt_le
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    {γ : ℝ → M} {a b : ℝ}
    (x : M)
    (hγ : ContMDiffOn I I 1 γ (Icc a b))
    (hIm : SetLike.range γ ⊆ (chartAt H x).source) :
    pathELength I γ a b ≤
      ∫⁻ t in Icc a b,
        ‖mfderivWithin I I γ (Icc a b) t 1‖ₑ := by
  sorry
