import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma isClosed_of_isClosedMap_preimage_compact {f : X → Y}
    (hf : IsClosedMap f)
    (hcomp : IsCompact (f ⁻¹' sY)) :
    IsClosed sY := by
  sorry

-- 7. Filters and limits

open Filter

variable {l : Filter X} {lα : Filter α} {lβ : Filter β} {x : X} {y : Y}
