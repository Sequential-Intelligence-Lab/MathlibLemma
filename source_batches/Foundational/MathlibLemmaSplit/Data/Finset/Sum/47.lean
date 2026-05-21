import Mathlib

lemma toLeft_bind {α β γ} (u : Finset (α ⊕ β)) (f : α → Finset γ) :
    u.toLeft.bind f = u.bind (fun x => match x with | .inl a => f a | .inr _ => ∅) := by
  sorry
