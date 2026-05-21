import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma isClosed_sigma_mk {ι : Type*} {X : ι → Type*}
    [∀ i, TopologicalSpace (X i)] {s : Set ι} {t : ∀ i, Set (X i)}
    (hs : IsClosed s) (ht : ∀ i, IsClosed (t i)) :
    IsClosed {p : Sigma X | p.1 ∈ s ∧ p.2 ∈ t p.1} := by
  sorry
