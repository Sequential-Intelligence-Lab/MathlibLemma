import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma MulAction.orbit_eq_singleton_of_mem_fixedPoints [Monoid M] [MulAction M α] {a : α}
    (h : a ∈ MulAction.fixedPoints M α) :
    MulAction.orbit M a = {a} := by
  have h_subset : MulAction.orbit M a ⊆ {a} := by
    intro x hx
    rcases hx with ⟨m, rfl⟩
    have h₁ : m • a = a := by
      have h₂ : a ∈ MulAction.fixedPoints M α := h
      have h₃ : ∀ (m : M), m • a = a := by
        simpa [MulAction.mem_fixedPoints] using h₂
      exact h₃ m
    simp [h₁]
  
  have h_superset : {a} ⊆ MulAction.orbit M a := by
    intro x hx
    have h₁ : x = a := by simpa using hx
    rw [h₁]
    -- Show that `a` is in its own orbit by using the identity element of `M`.
    have h₂ : (1 : M) • a = a := by
      have h₃ : a ∈ MulAction.fixedPoints M α := h
      have h₄ : ∀ (m : M), m • a = a := by
        simpa [MulAction.mem_fixedPoints] using h₃
      have h₅ := h₄ (1 : M)
      simpa using h₅
    -- Use the identity element to show `a` is in its orbit.
    exact ⟨1, by simp [h₂]⟩
  
  apply Set.Subset.antisymm h_subset h_superset