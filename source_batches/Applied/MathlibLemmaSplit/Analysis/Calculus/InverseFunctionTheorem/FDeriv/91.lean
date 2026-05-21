import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology
/-- 92. Local inverse preserves measure zero sets (under some measure-theoretic assumptions). -/
lemma HasStrictFDerivAt.localInverse_nullPreserving
    [CompleteSpace E]
    {μ : Measure F} {ν : Measure E}
    [SigmaFinite μ] [SigmaFinite ν]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x)
    (hμ : μ ≪ Measure.map f ν) :
    ∀ s, μ s = 0 → ν (hf.localInverse f f' x ⁻¹' s) = 0 := by
  sorry
