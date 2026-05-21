import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem spectrum.image_isUnit_sub_eq_empty
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (r : R) (h : IsUnit (algebraMap R A r - a)) :
    spectrum R a ∩ {r} = ∅ := by
  have h1 : r ∉ spectrum R a := by
    simp only [spectrum, Set.mem_setOf_eq]
    intro h2
    have h3 : ¬ IsUnit (algebraMap R A r - a) := by
      simpa using h2
    exfalso
    exact h3 h
  ext x
  simp only [Set.mem_inter, Set.mem_singleton_iff, Set.mem_empty_iff_false, iff_false]
  intro h
  rcases h with ⟨h2, h3⟩
  have h4 : x = r := h3
  rw [h4] at h2
  exact h1 h2