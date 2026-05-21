import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma isClosed_iff_isOpen_compl_subset {s : Set X} :
    IsClosed s ↔ ∀ t, t ⊆ sᶜ → IsOpen t := by
  sorry
