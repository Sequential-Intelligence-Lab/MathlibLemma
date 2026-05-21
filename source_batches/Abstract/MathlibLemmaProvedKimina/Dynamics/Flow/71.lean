import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

open Function

variable {τ α : Type*} [AddCommGroup τ] [TopologicalSpace τ] [IsTopologicalAddGroup τ]
  [TopologicalSpace α] (ϕ : Flow τ α) (s : Set α)

theorem Flow.reverse_isInvariant
    {τ α} [AddCommGroup τ] [TopologicalSpace τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (s : Set α) :
    IsInvariant ϕ.reverse s ↔ IsInvariant ϕ s := by
  unfold IsInvariant
  constructor
  · -- Assume IsInvariant (reverse ϕ) s, prove IsInvariant ϕ s
    intro h t x hx
    have h1 : Set.MapsTo (Flow.reverse ϕ (-t)) s s := by
      specialize h (-t)
      simpa using h
    have h2 : (Flow.reverse ϕ (-t)) x ∈ s := h1 hx
    have eq1 : (Flow.reverse ϕ (-t)) x = ϕ t x := by
      simp [Flow.reverse]
      all_goals
        have h_eq : -(-t : τ) = (t : τ) := by
          simp
        rw [h_eq]
    rw [eq1] at h2
    exact h2
  · -- Assume IsInvariant ϕ s, prove IsInvariant (reverse ϕ) s
    intro h t x hx
    have h1 : Set.MapsTo (ϕ (-t)) s s := by
      specialize h (-t)
      simpa using h
    have h2 : ϕ (-t) x ∈ s := h1 hx
    have eq1 : (Flow.reverse ϕ t) x = ϕ (-t) x := by
      simp [Flow.reverse]
    rw [eq1]
    exact h2