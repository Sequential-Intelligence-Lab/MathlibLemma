import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

structure Dummy := mk ::
  (X : Type)

lemma CompHausLike.isoEquivHomeo_left_inv
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} :
    Function.LeftInverse
      (CompHausLike.isoEquivHomeo (P := P) (X := X) (Y := Y)).invFun
      (CompHausLike.isoEquivHomeo (P := P) (X := X) (Y := Y)).toFun := by
  sorry