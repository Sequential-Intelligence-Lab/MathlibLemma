import Mathlib

lemma Filter.IsCobounded.map {α β} {r : β → β → Prop}
    (f : Filter α) (g : α → β)
    (hb : Filter.IsCobounded r (Filter.map g f)) :
    Filter.IsCobounded (fun x y => r (g x) (g y)) f := by
  sorry
