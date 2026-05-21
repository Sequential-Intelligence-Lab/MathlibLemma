import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

variable {α β γ ι κ : Type*}
variable {X : Type*} [TopologicalSpace X]
variable {Y : Type*} [TopologicalSpace Y]
variable {Z : Type*} [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}

lemma isClosed_iInter_of_antitone {s : ι → Set X}
    [Preorder ι]
    (hmono : Antitone s) (h : ∀ i, IsClosed (s i)) :
    IsClosed (⋂ i, s i) := by
  have h_main : IsClosed (⋂ i, s i) := by
    apply isClosed_iInter
    intro i
    exact h i
  exact h_main