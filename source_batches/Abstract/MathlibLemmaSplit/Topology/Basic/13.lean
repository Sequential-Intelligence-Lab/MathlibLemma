import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma IsClosed.sUnion {S : Set (Set X)} (hne : S.Nonempty) (hdir : DirectedOn (· ⊆ ·) S)
    (hF : ∀ s ∈ S, IsClosed s) :
    IsClosed (⋃₀ S) := by
  sorry
