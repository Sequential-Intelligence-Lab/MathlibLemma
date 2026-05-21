import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat



universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}

theorem isClosed_iInter_of_antitone {s : ι → Set X}
    [Preorder ι]
    (hmono : Antitone s) (h : ∀ i, IsClosed (s i)) :
    IsClosed (⋂ i, s i) := by
  have h1 : ∀ i : ι, IsOpen ((s i)ᶜ) := by
    intro i
    have h2 : IsClosed (s i) := h i
    exact h2.isOpen_compl
  have h3 : IsOpen ((⋂ i, s i)ᶜ) := by
    have h4 : (⋂ i, s i)ᶜ = ⋃ i : ι, (s i)ᶜ := by
      ext x
      simp
    rw [h4]
    apply isOpen_iUnion
    intro i
    exact h1 i
  exact isOpen_compl_iff.mp h3