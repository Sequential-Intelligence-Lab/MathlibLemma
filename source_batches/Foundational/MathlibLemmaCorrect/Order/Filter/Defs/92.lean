import Mathlib

lemma Filter.IsBoundedUnder.comp {α β γ} {r : γ → γ → Prop}
    (f : Filter α) (g : α → β) (h : β → γ)
    (hb : Filter.IsBoundedUnder (fun x y => r (h x) (h y)) f g) :
    Filter.IsBoundedUnder r f (fun x => h (g x)) := by
  sorry
