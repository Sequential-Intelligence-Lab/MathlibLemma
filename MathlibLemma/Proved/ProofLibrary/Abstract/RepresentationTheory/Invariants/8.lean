import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

variable {k : Type u} {G H : Type v} {V W X : Type w}

universe u v w

variable [CommSemiring k] [Group G] [Fintype G] [Invertible (Fintype.card G : k)]

open MonoidAlgebra GroupAlgebra

lemma average_smul_average (a : k) :
    a • GroupAlgebra.average k G =
      (algebraMap k (MonoidAlgebra k G) a) * GroupAlgebra.average k G := by
  -- Use the property of scalar multiplication in an algebra
  have h : a • (GroupAlgebra.average k G : MonoidAlgebra k G) = (algebraMap k (MonoidAlgebra k G) a) * (GroupAlgebra.average k G : MonoidAlgebra k G) := by
    -- This follows directly from the definition of scalar multiplication in an algebra
    simp [Algebra.smul_def]
    <;>
    rfl
  -- Cast the result back to the original type
  simpa [GroupAlgebra.average] using h
