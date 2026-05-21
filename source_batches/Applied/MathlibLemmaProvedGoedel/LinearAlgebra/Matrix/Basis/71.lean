import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

structure MyBasis (ι R M : Type*) : Type :=
  dummy : Unit

namespace MyBasis

@[simp] def toMatrixEquiv (e : MyBasis ι R M) : ι → ι :=
  fun i => i

lemma toMatrixEquiv_injective (e : MyBasis ι R M) :
  Function.Injective (toMatrixEquiv e) := by
  have h_main : Function.Injective (toMatrixEquiv e) := by
    intro i j h
    -- Since `toMatrixEquiv e` is the identity function, `h` directly gives us `i = j`.
    simp [toMatrixEquiv] at h
    exact h
  exact h_main