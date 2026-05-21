import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem HasDerivWithinAt.const_smul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {s : Set 𝕜} {x : 𝕜}
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (c : 𝕜) {f : 𝕜 → F} {f' : F}
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun y => c • f y) (c • f') s x := by
  have h1 : HasFDerivWithinAt (fun y : 𝕜 => c • f y) (c • (ContinuousLinearMap.smulRight (1 : 𝕜 →L[𝕜] 𝕜) f')) s x := by
    apply HasFDerivWithinAt.const_smul
    have h2 : HasFDerivWithinAt f (ContinuousLinearMap.smulRight (1 : 𝕜 →L[𝕜] 𝕜) f') s x := by
      simpa using hf
    exact h2
  have h2 : c • (ContinuousLinearMap.smulRight (1 : 𝕜 →L[𝕜] 𝕜) f') = ContinuousLinearMap.smulRight (1 : 𝕜 →L[𝕜] 𝕜) (c • f') := by
    ext t
    simp [mul_comm]
  rw [h2] at h1
  simpa using h1