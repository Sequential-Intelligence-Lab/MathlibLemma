import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem HasFDerivAtFilter.comp_const_left_filter'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {c : F} {f : G → E} {x : G} {L : Filter G}
    {f' : G →L[𝕜] E} :
    HasFDerivAtFilter f f' x L →
    HasFDerivAtFilter (fun y : G => (fun _ : F => c) (c)) (0 : G →L[𝕜] F) x L := by
  have h_eq : (fun y : G => (fun _ : F => c) (c)) = (fun y : G => c) := by
    funext y
    simp
  rw [h_eq]
  intro h
  apply hasFDerivAtFilter_const