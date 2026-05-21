import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma isClosed_of_closed_in_closed (hs : IsClosed s) (ht : IsClosed t)
    (hsub : t ⊆ s) :
    IsClosed (t : Set X) := by
  have := ht
  simpa using this
  -- but the final line is not obviously trivial; keep as sorry in real dev
  sorry
