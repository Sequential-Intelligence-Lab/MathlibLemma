import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem HasDerivAtFilter.const_smul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {x : 𝕜} {L : Filter 𝕜}
    (c : 𝕜) {f : 𝕜 → F} {f' : F}
    (hf : HasDerivAtFilter f f' x L) :
    HasDerivAtFilter (fun y => c • f y) (c • f') x L := by
  have h1 : HasFDerivAtFilter f (ContinuousLinearMap.smulRight (1 : 𝕜 →L[𝕜] 𝕜) f') x L := hf
  have h2 : HasFDerivAtFilter (fun y : 𝕜 => c • f y) (c • (ContinuousLinearMap.smulRight (1 : 𝕜 →L[𝕜] 𝕜) f')) x L := by
    apply HasFDerivAtFilter.const_smul
    exact h1
  have h3 : c • (ContinuousLinearMap.smulRight (1 : 𝕜 →L[𝕜] 𝕜) f') = ContinuousLinearMap.smulRight (1 : 𝕜 →L[𝕜] 𝕜) (c • f') := by
    ext d
    simp [ContinuousLinearMap.smulRight_apply]
    all_goals ring
  have h4 : HasFDerivAtFilter (fun y : 𝕜 => c • f y) (ContinuousLinearMap.smulRight (1 : 𝕜 →L[𝕜] 𝕜) (c • f')) x L := by
    rw [show c • (ContinuousLinearMap.smulRight (1 : 𝕜 →L[𝕜] 𝕜) f') = ContinuousLinearMap.smulRight (1 : 𝕜 →L[𝕜] 𝕜) (c • f') by exact h3] at h2
    exact h2
  exact h4
