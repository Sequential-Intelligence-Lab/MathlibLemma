import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma lim_map_of_comp_equiv {f : X → Y} {e : X ≃ X}
    (he : Continuous e) (he' : Continuous e.symm)
    {l : Filter X} (h : ∃ x, l ≤ 𝓝 x) :
    lim (map (f ∘ e) l) = lim (map f (map e l)) := by
  sorry
