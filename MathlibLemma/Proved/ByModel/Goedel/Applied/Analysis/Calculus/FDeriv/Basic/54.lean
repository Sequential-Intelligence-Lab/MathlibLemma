import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem DifferentiableAt.hasFDerivAtFilter_nhdsWithin_of_subset_closure
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set E} {x : E} {f : E → F}
    (hf : DifferentiableAt 𝕜 f x)
    (hxs : x ∈ closure s) :
    HasFDerivAtFilter f (fderiv 𝕜 f x) x (𝓝[ s] x : Filter E) := by
  have h1 : HasFDerivAt f (fderiv 𝕜 f x) x := by
    apply hf.hasFDerivAt
  
  have h2 : (𝓝[s] x : Filter E) ≤ 𝓝 x := by
    apply nhdsWithin_le_nhds
  
  have h3 : HasFDerivAtFilter f (fderiv 𝕜 f x) x (𝓝[s] x : Filter E) := by
    apply HasFDerivAt.hasFDerivAtFilter h1 h2
  
  exact h3