import Mathlib

lemma toRight_attach {α β} (u : Finset (α ⊕ β)) :
    u.toRight.attach = u.attach.filterMap
      (fun x =>
        match x.1 with
        | .inl _ => none
        | .inr b => some ⟨b, by
            have := ?_ ; exact this⟩)
      (by
        intro x y hx hy; cases x <;> cases y <;> simp at hx hy ⊢) := by
  sorry
