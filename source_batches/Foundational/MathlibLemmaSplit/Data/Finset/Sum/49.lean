import Mathlib

lemma toLeft_attach {α β} (u : Finset (α ⊕ β)) :
    u.toLeft.attach = u.attach.filterMap
      (fun x =>
        match x.1 with
        | .inl a => some ⟨a, by
            have := ?_ ; exact this⟩
        | .inr _ => none)
      (by
        intro x y hx hy; cases x <;> cases y <;> simp at hx hy ⊢) := by
  sorry
