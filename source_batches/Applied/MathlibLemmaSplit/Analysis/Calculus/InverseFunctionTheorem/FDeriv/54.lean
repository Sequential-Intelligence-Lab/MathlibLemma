import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 55. If a function is strictly differentiable at each point, it is locally Lipschitz on compact sets. -/
lemma HasStrictFDerivAt.locallyLipschitzOn_compact
    {f : E → F} {K : Set E} (hK : IsCompact K)
    (hf : ∀ x ∈ K, ∃ f' : E →L[𝕜] F, HasStrictFDerivAt f f' x) :
    ∃ C ≥ (0 : ℝ), ∀ x ∈ K, ∀ y ∈ K,
      dist (f x) (f y) ≤ C * dist x y := by
  sorry
