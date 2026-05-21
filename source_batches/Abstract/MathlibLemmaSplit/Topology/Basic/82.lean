import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma finite_of_discrete_closed_singletons
    (h : ∀ x : X, IsClosed ({x} : Set X))
    (hs : IsClosed (univ : Set X)) :
    (univ : Set X).Finite := by
  sorry

-- 12. Interplay with order topology

variable [Preorder X] [TopologicalSpace X]
  [OrderClosedTopology X] {a b : X}
