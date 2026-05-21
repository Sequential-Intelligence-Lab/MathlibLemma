import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 3. If `f` is strictly differentiable with derivative `0`, it is locally constant on a ball. -/
lemma HasStrictFDerivAt.locallyConstant_of_fderiv_eq_zero
    {f : E → F} {x : E}
    (hf : HasStrictFDerivAt f (0 : E →L[𝕜] F) x) :
    ∃ r > (0 : ℝ), ∀ y ∈ Metric.ball x r, f y = f x := by
  sorry
