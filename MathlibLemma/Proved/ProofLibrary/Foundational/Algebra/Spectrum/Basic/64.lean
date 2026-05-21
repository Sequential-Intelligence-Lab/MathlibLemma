import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma spectrum.subset_twoPoint
    {𝕜 A : Type*} [Field 𝕜] [Ring A] [Algebra 𝕜 A]
    (a : A) (p q : 𝕜)
    (h : ∀ r ∈ spectrum 𝕜 a, r = p ∨ r = q) :
    spectrum 𝕜 a ⊆ {p, q} := by
  have h_main : spectrum 𝕜 a ⊆ {p, q} := by
    intro r hr
    have h₁ : r = p ∨ r = q := h r hr
    cases h₁ with
    | inl h₁ =>
      -- Case: r = p
      rw [h₁]
      simp [Set.mem_insert, Set.mem_singleton_iff]
    | inr h₁ =>
      -- Case: r = q
      rw [h₁]
      simp [Set.mem_insert, Set.mem_singleton_iff]
  exact h_main
