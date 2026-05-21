import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma groupHomology.cyclesMap_zero_hom
    {k : Type u} [CommRing k]
    {G : Type u} [Group G]
    {H : Type u} [Group H]
    {A : Rep k G} {B : Rep k H}
    (f : G →* H) (n : ℕ) :
    groupHomology.cyclesMap f (0 : A ⟶ (Action.res _ f).obj B) n = 0 := by
  -- Simplify the cycles map for the zero homomorphism using the definition of cyclesMap
  simp [groupHomology.cyclesMap]
  -- Use the fact that the zero homomorphism induces the zero map on homology
  <;> aesop