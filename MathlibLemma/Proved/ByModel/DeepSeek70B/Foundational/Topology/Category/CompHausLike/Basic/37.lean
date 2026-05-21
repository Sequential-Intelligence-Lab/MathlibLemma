import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma CompHausLike.const_apply
    {P : TopCat.{u} → Prop}
    (T S : CompHausLike P) (s : S) (t : T) :
    (CompHausLike.const (P := P) T (S := S) s) t = s := by
  -- Simplify the expression using the definition of `const`
  simp [CompHausLike.const]
  -- The `simp` tactic automatically applies the definition of `const` and simplifies the expression to `s`
  <;> rfl