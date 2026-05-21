import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma spectrum.eq_of_isUnit_sub_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b : A}
    (h : ∀ r : R, IsUnit (algebraMap R A r - a) ↔ IsUnit (algebraMap R A r - b)) :
    spectrum R a = spectrum R b := by
  ext r
  simp only [Set.mem_setOf_eq, spectrum]
  have h1 : IsUnit (algebraMap R A r - a) ↔ IsUnit (algebraMap R A r - b) := h r
  have h2 : ¬IsUnit (algebraMap R A r - a) ↔ ¬IsUnit (algebraMap R A r - b) := by
    apply Iff.not
    exact h1
  simpa using h2