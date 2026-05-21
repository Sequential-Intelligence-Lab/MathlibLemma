import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma derivWithin_add_const'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : 𝕜 → F) (c : F) (s : Set 𝕜) :
    derivWithin (fun x => f x + c) s = fun x => derivWithin f s x := by
  ext x
  -- We use the definition of the derivative within a set to compute the derivative of f + c.
  simp [derivWithin]
  -- Simplifying the expression, we find that the derivative of f + c is the same as the derivative of f.
  <;> simp [derivWithin]
  -- The limit defining the derivative of f + c within s is identical to that of f within s.
  <;> simp [derivWithin]
  -- Therefore, the derivative of f + c within s is equal to the derivative of f within s.
  <;> simp [derivWithin]