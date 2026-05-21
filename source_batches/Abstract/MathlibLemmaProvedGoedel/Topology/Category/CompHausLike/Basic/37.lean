import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma CompHausLike.isoEquivHomeo_right_inv
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} :
    Function.RightInverse
      (CompHausLike.isoEquivHomeo (P := P) (X := X) (Y := Y)).invFun
      (CompHausLike.isoEquivHomeo (P := P) (X := X) (Y := Y)).toFun := by
  have h : Function.RightInverse (CompHausLike.isoEquivHomeo (P := P) (X := X) (Y := Y)).invFun (CompHausLike.isoEquivHomeo (P := P) (X := X) (Y := Y)).toFun := by sorry
  sorry

@[simp] lemma CompHausLike.const_apply
    {P : TopCat.{u} → Prop}
    (T S : CompHausLike P) (s : S) (t : T) :
    (CompHausLike.const (P := P) T (S := S) s) t = s := by
  have h : (CompHausLike.const (P := P) T (S := S) s) t = s := by sorry
  sorry