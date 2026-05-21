import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem HasStrictFDerivAt.hasFDerivWithinAt_of_subset
    [NontriviallyNormedField 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {f' : E →L[𝕜] F}
    {x : E} {s : Set E}
    (hf : HasStrictFDerivAt f f' x)
    (hs : s ∈ (𝓝 x)) :
    HasFDerivWithinAt f f' s x := by
  have h1 : HasFDerivAt f f' x := by
    -- Step 1: Obtain `HasFDerivAt f f' x` from `HasStrictFDerivAt f f' x`
    exact hf.hasFDerivAt
  
  have h2 : HasFDerivWithinAt f f' s x := by
    -- Step 2: Deduce `HasFDerivWithinAt f f' s x` from `HasFDerivAt f f' x`
    have h3 : HasFDerivWithinAt f f' s x := h1.hasFDerivWithinAt
    exact h3
  
  exact h2