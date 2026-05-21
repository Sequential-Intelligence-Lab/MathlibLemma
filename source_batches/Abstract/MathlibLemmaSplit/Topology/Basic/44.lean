import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
-- 5. Connectedness and components

lemma isClopen_iff_connected_component_subset {x : X} {s : Set X} :
    IsClosed s ∧ IsOpen s ↔ connectedComponent x ⊆ s ∨ connectedComponent x ⊆ sᶜ := by
  sorry
