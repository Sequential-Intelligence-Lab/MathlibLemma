import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma limUnder_comp_equiv [Nonempty X] {e : X ≃ X}
    (he : Continuous e) (he' : Continuous e.symm)
    {f : Filter α} {g : α → X}
    (h : ∃ x, Tendsto g f (𝓝 x)) :
    limUnder f (e ∘ g) = e (limUnder f g) := by
  sorry
