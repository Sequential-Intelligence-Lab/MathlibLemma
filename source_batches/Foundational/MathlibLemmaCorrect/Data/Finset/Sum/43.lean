import Mathlib

lemma toLeft_filter_inl {α β} (u : Finset (α ⊕ β)) :
    u.filter (fun x => match x with | .inl _ => True | .inr _ => False) =
      u.toLeft.map .inl := by
  sorry
