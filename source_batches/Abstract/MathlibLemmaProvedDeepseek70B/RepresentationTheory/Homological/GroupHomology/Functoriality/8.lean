import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma groupHomology.chainsMap_zero_right
    {k G : Type u} [CommRing k] [Group G]
    (A B : Rep k G) :
    groupHomology.chainsMap (MonoidHom.id G) (0 : A ⟶ B) = 0 := by
  -- We use the fact that the chains map is functorial and the zero map property.
  apply groupHomology.chainsMap_zero
  -- The identity map on G is used to show that the chains map is well-defined.
  <;> simp [MonoidHom.id]
  -- Simplifying with the identity map, we confirm that the chains map is zero.
  <;> simp