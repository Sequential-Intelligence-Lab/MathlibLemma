import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma derivWithin_unique_of_convex {f : ℝ → ℝ} {D : Set ℝ} {x : ℝ}
    (hD : Convex ℝ D)
    (hx : x ∈ interior D)
    {d1 d2 : ℝ}
    (h1 : HasDerivWithinAt f d1 D x)
    (h2 : HasDerivWithinAt f d2 D x) :
    d1 = d2 := by
  have hU_exists : ∃ (U : Set ℝ), IsOpen U ∧ x ∈ U ∧ U ⊆ D := by
    have h : x ∈ interior D := hx
    have h₁ : ∃ (U : Set ℝ), IsOpen U ∧ x ∈ U ∧ U ⊆ D := by
      -- Use the definition of interior to find an open set U such that x ∈ U ⊆ D
      have h₂ : ∃ (U : Set ℝ), IsOpen U ∧ x ∈ U ∧ U ⊆ D := by
        -- Since x is in the interior of D, there exists an open set U containing x that is a subset of D
        refine' ⟨interior D, isOpen_interior, hx, _⟩
        -- The interior of D is open and x ∈ interior D, and we need to show interior D ⊆ D
        have h₃ : interior D ⊆ D := interior_subset
        exact h₃
      exact h₂
    exact h₁
  
  obtain ⟨U, hU_open, hU_mem, hU_subset⟩ := hU_exists
  
  have h1U : HasDerivWithinAt f d1 U x := by
    have h : HasDerivWithinAt f d1 D x := h1
    have h' : HasDerivWithinAt f d1 U x := h.mono hU_subset
    exact h'
  
  have h2U : HasDerivWithinAt f d2 U x := by
    have h : HasDerivWithinAt f d2 D x := h2
    have h' : HasDerivWithinAt f d2 U x := h.mono hU_subset
    exact h'
  
  have h1' : HasDerivAt f d1 x := by
    have h : HasDerivWithinAt f d1 U x := h1U
    have h' : HasDerivAt f d1 x := h.hasDerivAt (hU_open.mem_nhds hU_mem)
    exact h'
  
  have h2' : HasDerivAt f d2 x := by
    have h : HasDerivWithinAt f d2 U x := h2U
    have h' : HasDerivAt f d2 x := h.hasDerivAt (hU_open.mem_nhds hU_mem)
    exact h'
  
  have h_main : d1 = d2 := by
    have h : HasDerivAt f d1 x := h1'
    have h' : HasDerivAt f d2 x := h2'
    have h'' : d1 = d2 := HasDerivAt.unique h h'
    exact h''
  
  exact h_main