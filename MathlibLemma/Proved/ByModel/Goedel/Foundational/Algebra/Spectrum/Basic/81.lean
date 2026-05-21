import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma resolventSet.nonempty_of_closed_spectrum
    {R A : Type*} [TopologicalSpace R]
    [CommRing R] [Ring A] [Algebra R A]
    (a : A) (hclosed : IsClosed (spectrum R a)) :
    (resolventSet R a).Nonempty ∨ spectrum R a = Set.univ := by
  have h_main : (resolventSet R a).Nonempty ∨ spectrum R a = Set.univ := by
    by_cases h : (resolventSet R a).Nonempty
    · -- Case: resolventSet R a is nonempty
      exact Or.inl h
    · -- Case: resolventSet R a is empty
      have h₁ : resolventSet R a = ∅ := by
        rw [Set.not_nonempty_iff_eq_empty] at h
        exact h
      have h₂ : spectrum R a = Set.univ := by
        have h₃ : spectrum R a = (resolventSet R a)ᶜ := by
          ext r
          simp [spectrum, resolventSet, Set.mem_compl_iff]
          <;> tauto
        rw [h₃]
        rw [h₁]
        simp
      exact Or.inr h₂
  exact h_main