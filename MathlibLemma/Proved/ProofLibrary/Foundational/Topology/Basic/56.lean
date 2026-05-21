import Mathlib

universe u v w x

variable {α β γ X Y Z ι κ : Type*}

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}

open Filter

lemma lim_map_of_comp_equiv {f : X → Y} {e : X ≃ X}
    (he : Continuous e) (he' : Continuous e.symm)
    {l : Filter X} :
    Tendsto (f ∘ e) l (Filter.map f (Filter.map e l)) := by
  -- Unfold the definition of `Tendsto`
  unfold Tendsto
  -- Use the standard lemma `Filter.map_map` to rewrite `map f (map e l)`
  have h : Filter.map f (Filter.map e l) = Filter.map (f ∘ e) l := by
    -- `e` is coerced to a function `X → X` as `⇑e`
    simpa [Function.comp] using
      (Filter.map_map (f := (⇑e)) (g := f) (m := l))
  -- Rewrite the goal using `h` and close with reflexivity
  simpa [h] using (le_rfl : Filter.map (f ∘ e) l ≤ Filter.map (f ∘ e) l)
