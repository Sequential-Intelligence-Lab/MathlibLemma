import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma resolventSet.eq_of_spectrum_eq
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    {a b : A}
    (h : spectrum R a = spectrum R b) :
    resolventSet R a = resolventSet R b := by
  have h_main : ∀ (r : R), r ∈ resolventSet R a ↔ r ∈ resolventSet R b := by
    intro r
    have h₁ : r ∈ resolventSet R a ↔ r ∉ spectrum R a := by
      simp [resolventSet, spectrum, Set.mem_setOf_eq]
      <;>
      tauto
    have h₂ : r ∈ resolventSet R b ↔ r ∉ spectrum R b := by
      simp [resolventSet, spectrum, Set.mem_setOf_eq]
      <;>
      tauto
    have h₃ : r ∉ spectrum R a ↔ r ∉ spectrum R b := by
      have h₄ : r ∈ spectrum R a ↔ r ∈ spectrum R b := by
        rw [h]
      simp only [not_iff_not] at h₄ ⊢
      tauto
    simp only [h₁, h₂]
    tauto
  
  have h_final : resolventSet R a = resolventSet R b := by
    apply Set.ext
    intro r
    exact h_main r
  
  exact h_final