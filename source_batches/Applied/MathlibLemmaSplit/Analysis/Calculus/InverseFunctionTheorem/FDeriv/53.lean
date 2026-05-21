import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 54. If a function is strictly differentiable at each point of a compact set, the derivative is bounded there. -/
lemma HasStrictFDerivAt.bound_on_compact
    {f : E → F} {K : Set E} (hK : IsCompact K)
    (hf : ∀ x ∈ K, ∃ f' : E →L[𝕜] F, HasStrictFDerivAt f f' x) :
    ∃ C ≥ (0 : ℝ), ∀ x ∈ K, ∀ f' : E →L[𝕜] F, HasStrictFDerivAt f f' x → ‖f'‖ ≤ C := by
  sorry
