import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma isClosed_prod_mk {s : Set X₁} {t : Set X₂}
    (hs : IsClosed s) (ht : IsClosed t) :
    IsClosed (s ×ˢ t : Set (X₁ × X₂)) := by
  sorry
