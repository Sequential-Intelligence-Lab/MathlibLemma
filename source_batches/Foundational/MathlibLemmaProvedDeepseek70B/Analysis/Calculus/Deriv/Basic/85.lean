import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma derivWithin_inter_self
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (s : Set 𝕜) (x : 𝕜) :
    derivWithin f (s ∩ s) x = derivWithin f s x := by
  -- Use the definition of the derivative within a set and simplify the intersection.
  rw [derivWithin, derivWithin]
  -- Since the intersection of a set with itself is the set itself, the restrictions on h are the same.
  <;> simp [Set.mem_inter_iff]
  -- The limits are therefore the same, and the derivatives are equal.
  <;> rw [tsum_filter]
  <;> simp [Set.mem_inter_iff]