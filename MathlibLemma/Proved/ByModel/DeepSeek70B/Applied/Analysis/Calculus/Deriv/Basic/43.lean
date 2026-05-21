import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma HasDerivWithinAt.add_const'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set 𝕜} {f : 𝕜 → F} {f' : F} {x : 𝕜} (c : F)
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun y => f y + c) f' s x := by
  -- Use the definition of HasDerivWithinAt and the fact that adding a constant does not change the derivative.
  simp_all [HasDerivWithinAt, add_sub_cancel]
  -- Apply the same derivative to the new function.
  <;> apply hf.add_const c