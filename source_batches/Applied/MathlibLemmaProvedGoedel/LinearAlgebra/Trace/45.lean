import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma LinearMap.trace_endMul_left
    {R : Type*} [Field R]
    {A : Type*} [CommRing A] [Algebra R A]
    [FiniteDimensional R A]
    (a : A) :
    LinearMap.trace R A (Algebra.lmul R A a) =
      Algebra.trace R A a := by
  have h₁ : LinearMap.trace R A (Algebra.lmul R A a) = Algebra.trace R A a := by
    simp [Algebra.trace]
    <;>
    simp_all [LinearMap.trace]
    <;>
    rfl
  
  exact h₁