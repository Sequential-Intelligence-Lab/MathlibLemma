import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

/-- Newton map preserves algebraic elements over the base field. -/
lemma Polynomial.algebraic_newtonMap
    {K : Type*} [Field K]
    (P : Polynomial K) {x : K}
    (hx : IsAlgebraic K x) :
    IsAlgebraic K (P.newtonMap x) := by
  use Polynomial.X - Polynomial.C (P.newtonMap x)
  constructor
  · exact (Polynomial.monic_X_sub_C (P.newtonMap x)).ne_zero
  · simp [Polynomial.eval]