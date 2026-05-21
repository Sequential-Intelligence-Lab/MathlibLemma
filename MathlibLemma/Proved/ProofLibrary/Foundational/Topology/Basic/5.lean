import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}

theorem isOpen_iUnion_of_monotone {ι : Type*} [Preorder ι] {s : ι → Set X}
    (hmono : Monotone s) (h : ∀ i, IsOpen (s i)) :
    IsOpen (⋃ i, s i) := by
  apply isOpen_iUnion
  intro i
  exact h i
