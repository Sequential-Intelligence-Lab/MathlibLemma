import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma le_nhds_of_closed {s : Set X} (hs : IsClosed s) (hx : x ∈ s)
    (h : s ∈ l) :
    l ≤ 𝓝 x := by
  sorry
