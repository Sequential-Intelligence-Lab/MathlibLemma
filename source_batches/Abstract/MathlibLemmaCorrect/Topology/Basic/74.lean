import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
-- 10. Misc: countability, bases, etc.

lemma isOpen_of_isTopologicalBasis_mem {B : Set (Set X)}
    (hB : IsTopologicalBasis B) {s : Set X}
    (hs : s ∈ B) :
    IsOpen s := by
  sorry
