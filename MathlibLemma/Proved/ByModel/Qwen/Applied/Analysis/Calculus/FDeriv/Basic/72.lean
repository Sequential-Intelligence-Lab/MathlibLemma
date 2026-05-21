import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem HasFDerivAt.comp_const_right'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {c : E} {f : G → F} {x : G}
    {f' : G →L[𝕜] F} :
    HasFDerivAt f f' x →
    HasFDerivAt (fun y : G => (fun _ : E => c) (c)) (0 : G →L[𝕜] E) x := by
  intro h
  apply hasFDerivAt_const c x