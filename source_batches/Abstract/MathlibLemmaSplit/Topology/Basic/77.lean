import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma exists_open_nhds_inter_closed_subset {x : X} {s : Set X}
    (hx : x ∈ s) (hs : IsClosed s) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ closure U ⊆ s := by
  sorry
