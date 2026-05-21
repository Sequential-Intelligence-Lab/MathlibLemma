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
lemma eventually_riemannianEDist_lt_of_mem_nhds
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsContinuousRiemannianBundle E (fun x : M => TangentSpace I x)]
    [IsManifold I 1 M]
    (x : M) {s : Set M} (hs : s ∈ 𝓝 x) :
    ∃ c > 0, ∀ᶠ y in 𝓝 x, y ∈ s ∧ riemannianEDist I x y < c := by
  sorry
