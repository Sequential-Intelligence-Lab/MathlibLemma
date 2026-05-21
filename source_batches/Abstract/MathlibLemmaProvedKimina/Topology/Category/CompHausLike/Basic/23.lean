import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem CompHausLike.compHausLikeToTop_obj_isT2
    (P : TopCat.{u} → Prop) (X : CompHausLike P) :
    T2Space ((CompHausLike.compHausLikeToTop P).obj X) := by
  sorry