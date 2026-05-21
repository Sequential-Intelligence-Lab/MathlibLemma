import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
-- 6. Compactness via open and closed sets

lemma isClosed_of_compact_compl {s : Set X}
    (hcomp : IsCompact sᶜ) :
    IsClosed s := by
  sorry
