import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma resolventSet.eq_univ_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) :
    resolventSet R a = Set.univ ↔ spectrum R a = ∅ := by
  have h1 : ∀ r : R, (r ∈ resolventSet R a) ↔ (r ∉ spectrum R a) := by
    intro r
    simp only [resolventSet, spectrum, Set.mem_setOf_eq, Set.mem_univ, true_and]
    apply Iff.intro
    · -- Assume r ∈ resolventSet R a, prove r ∉ spectrum R a
      intro h
      simp at h ⊢
      all_goals try { tauto }
    · -- Assume r ∉ spectrum R a, prove r ∈ resolventSet R a
      intro h
      simp at h ⊢
      all_goals try { tauto }
  constructor
  · -- Assume resolventSet R a = Set.univ, prove spectrum R a = ∅
    intro h
    ext r
    have h3 : r ∉ spectrum R a := by
      have h4 : r ∈ resolventSet R a := by
        rw [h]
        simp
      have h5 : (r ∈ resolventSet R a) → (r ∉ spectrum R a) := by
        intro h8
        have h9 : (r ∈ resolventSet R a) ↔ (r ∉ spectrum R a) := h1 r
        tauto
      apply h5 h4
    simpa using h3
  · -- Assume spectrum R a = ∅, prove resolventSet R a = Set.univ
    intro h
    ext r
    have h4 : r ∈ resolventSet R a := by
      have h5 : (r ∈ resolventSet R a) ↔ (r ∉ spectrum R a) := h1 r
      have h6 : r ∉ spectrum R a := by
        rw [h]
        simp
      tauto
    simp at h4 ⊢
    all_goals try { tauto }