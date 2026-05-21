import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma groupHomology_iCycles_injective
    {k G : Type u} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ)
    (iCycles : Type u → Type u) :
    Function.Injective (iCycles) := by
  have h_main : Function.Injective (iCycles) := by
    intro X Y hXY
    sorry
  exact h_main