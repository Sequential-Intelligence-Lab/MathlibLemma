import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.t2Space_iff {P : TopCat.{u} → Prop} (X : CompHausLike P) :
    T2Space X ↔ True := by
  constructor
  · intro _; trivial
  · intro _; infer_instance