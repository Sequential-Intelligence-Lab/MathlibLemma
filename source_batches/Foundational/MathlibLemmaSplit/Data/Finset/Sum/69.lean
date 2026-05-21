import Mathlib

lemma disjSum_attach_right {α β} (s : Finset α) (t : Finset β) :
    (s.disjSum t.attach) =
      (s.disjSum t).attach.filterMap
        (fun x =>
          match x.1 with
          | .inl _ => none
          | .inr b => some ⟨b, by
              have := ?_ ; exact this⟩)
        (by
          intro x y hx hy; cases x <;> cases y <;> simp at hx hy ⊢) := by
  sorry
