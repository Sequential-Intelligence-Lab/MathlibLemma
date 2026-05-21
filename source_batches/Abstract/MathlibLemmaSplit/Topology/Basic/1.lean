import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma isClosed_sUnion_of_antichain (hA : ∀ s ∈ A, IsClosed s)
    (hanti : ∀ {s t}, s ∈ A → t ∈ A → s ≠ t → Disjoint s t) :
    IsClosed (⋃₀ A) := by
  sorry
