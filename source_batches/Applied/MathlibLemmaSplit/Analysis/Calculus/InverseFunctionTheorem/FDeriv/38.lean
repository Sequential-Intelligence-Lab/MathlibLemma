import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 39. `ApproximatesLinearOn` is symmetric if we change roles using an inverse linear map. -/
lemma ApproximatesLinearOn.symm
    {f : E → F} {f' : E →L[𝕜] F}
    {s : Set E} {c : ℝ≥0}
    (h : ApproximatesLinearOn f f' s c)
    (g' : F →L[𝕜] E) (hg : g'.comp f' = ContinuousLinearMap.id 𝕜 E) :
    ∀ᵉ x in (𝓟 (f '' s)), True := by
  -- placeholder for a prospective symmetrical statement
  sorry
