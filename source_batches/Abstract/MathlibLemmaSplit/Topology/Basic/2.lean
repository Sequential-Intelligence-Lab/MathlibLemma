import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma isClosed_Union_subtype {p : ι → Prop} {s : ι → Set X}
    (h : ∀ i, IsClosed (s i)) :
    IsClosed (⋃ i : Subtype p, s i.val) := by
  sorry
