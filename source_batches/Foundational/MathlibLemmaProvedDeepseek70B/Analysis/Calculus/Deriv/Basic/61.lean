import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma derivWithin_inter_eq_derivWithin_inter'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s t : Set 𝕜) (x : 𝕜) :
    derivWithin f (s ∩ t) x = derivWithin f (t ∩ s) x := by
  -- Use the property that the intersection of two sets is symmetric.
  rw [Set.inter_comm]
  -- Use the property that the derivative within a set is symmetric with respect to the intersection.
  <;> apply derivWithin_inter