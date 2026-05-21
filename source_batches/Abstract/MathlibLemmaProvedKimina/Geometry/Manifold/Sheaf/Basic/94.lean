import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


universe u v

open Set

variable {α : Type u} {β : Type v}

/-- The range of a function is the set of its values. -/
theorem sheaf_section_image_eq
    (f : α → β) :
    Set.range f = {y | ∃ x : α, f x = y} := by
  have h1 : ∀ y : β, y ∈ Set.range f ↔ ∃ x : α, f x = y := by
    intro y
    simp only [Set.mem_range]
    <;> try { 
      constructor 
      <;> try { 
        rintro ⟨x, hx⟩ 
        all_goals 
          try { 
            exact ⟨x, hx⟩ 
          } 
      } 
    }
  ext y
  have h2 : y ∈ Set.range f ↔ y ∈ {y | ∃ x : α, f x = y} := by
    have eq1 : y ∈ Set.range f ↔ ∃ x : α, f x = y := h1 y
    have eq2 : y ∈ {y | ∃ x : α, f x = y} ↔ ∃ x : α, f x = y := by
      simp only [Set.mem_setOf_eq]
    tauto
  tauto