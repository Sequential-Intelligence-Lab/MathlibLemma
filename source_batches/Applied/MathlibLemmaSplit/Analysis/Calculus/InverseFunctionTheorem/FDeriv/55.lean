import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 56. Local inverse is measurable near the base point when `f` is measurable. -/
lemma HasStrictFDerivAt.localInverse_measurableAtFilter
    [CompleteSpace E] [MeasurableSpace E] [MeasurableSpace F]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x)
    (hfm : Measurable f) :
    MeasurableAtFilter (hf.localInverse f f' x) (𝓝 (f x)) := by
  sorry
