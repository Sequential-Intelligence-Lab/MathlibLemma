import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 41. `ApproximatesLinearOn` at a point implies little-o control with norm. -/
lemma ApproximatesLinearOn.isLittleO_nhds
    {f : E → F} {f' : E →L[𝕜] F}
    {s : Set E} {c : ℝ≥0}
    (h : ApproximatesLinearOn f f' s c) {x : E} (hx : x ∈ s) :
    (fun y => f y - f x - f' (y - x)) =o[𝓝 x] fun y => ‖y - x‖ := by
  sorry
