import Mathlib

lemma toRight_filter_inr {α β} (u : Finset (α ⊕ β)) :
    u.filter (fun x => match x with | .inl _ => False | .inr _ => True) =
      u.toRight.map .inr := by
  sorry
