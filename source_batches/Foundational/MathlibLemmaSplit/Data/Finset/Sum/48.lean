import Mathlib

lemma toRight_bind {α β γ} (u : Finset (α ⊕ β)) (g : β → Finset γ) :
    u.toRight.bind g = u.bind (fun x => match x with | .inl _ => ∅ | .inr b => g b) := by
  sorry
