import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma spectrum.inter_resolventSet_eq_empty
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a ∩ resolventSet R a = ∅ := by
  ext r
  simp only [Set.mem_inter_iff, Set.mem_empty_iff_false, iff_false]
  intro h
  rcases h with ⟨hs, hr⟩
  have h5 : r ∈ spectrum R a := hs
  have h6 : r ∈ resolventSet R a := hr
  have h7 : ¬ IsUnit (a - r • (1 : A)) := by
    have h8 : r ∈ spectrum R a := h5
    simp only [spectrum, Set.mem_setOf_eq] at h8 ⊢
    all_goals tauto
  have h8 : IsUnit (a - r • (1 : A)) := by
    have h9 : r ∈ resolventSet R a := h6
    simp only [resolventSet, Set.mem_setOf_eq] at h9 ⊢
    all_goals tauto
  exfalso
  exact h7 h8