import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma spectrum.eq_of_eq_on_resolventSet
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    {a b : A}
    (h : ∀ r : R, r ∈ resolventSet R a ↔ r ∈ resolventSet R b) :
    spectrum R a = spectrum R b := by
  ext r
  have h1 : r ∈ spectrum R a ↔ r ∉ resolventSet R a := by
    simp [spectrum, resolventSet, Set.mem_compl_iff, Set.mem_univ]
  have h2 : r ∈ spectrum R b ↔ r ∉ resolventSet R b := by
    simp [spectrum, resolventSet, Set.mem_compl_iff, Set.mem_univ]
  rw [h1, h2]
  have h3 : r ∈ resolventSet R a ↔ r ∈ resolventSet R b := h r
  have h4 : r ∉ resolventSet R a ↔ r ∉ resolventSet R b := by
    have h5 : r ∈ resolventSet R a ↔ r ∈ resolventSet R b := h3
    have h6 : r ∉ resolventSet R a ↔ ¬ (r ∈ resolventSet R a) := by simp
    have h7 : r ∉ resolventSet R b ↔ ¬ (r ∈ resolventSet R b) := by simp
    have h8 : ¬ (r ∈ resolventSet R a) ↔ ¬ (r ∈ resolventSet R b) := by
      have h9 : r ∈ resolventSet R a ↔ r ∈ resolventSet R b := h5
      tauto
    rw [h6, h7]
    tauto
  exact h4