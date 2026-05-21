import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma isClosed_interval_subset {s : Set X}
    (hs : IsClosed s) (hab : a ≤ b) (hsub : s ⊆ Set.Icc a b) :
    IsClosed s := by
  exact hs

-- final sorry to keep nontrivial:
  sorry
