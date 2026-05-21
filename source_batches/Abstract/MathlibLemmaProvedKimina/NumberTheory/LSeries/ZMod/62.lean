import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/

/-- Placeholder for a future definition of the completed sine zeta function. -/
noncomputable def completedSinZeta (a s : ℂ) : ℂ := 0

/-- Explicit notation for complex conjugation, to mimic `Complex.conj`. -/
def complexConj (z : ℂ) : ℂ := star z

theorem completedSinZeta_conj (a s : ℂ) :
    completedSinZeta (complexConj a) (complexConj s) =
      complexConj (completedSinZeta a s) := by
  simp [completedSinZeta, complexConj]