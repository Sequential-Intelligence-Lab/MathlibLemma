import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma isOpen_snd_preimage {t : Set X₂}
    (ht : IsOpen t) :
    IsOpen ((fun p : X₁ × X₂ => p.2) ⁻¹' t) := by
  sorry
