import Mathlib

lemma disjSum_attach_left {α β} (s : Finset α) (t : Finset β) :
    (s.attach.disjSum t) =
      (s.disjSum t).attach.filterMap
        (fun x =>
          match x.1 with
          | .inl a => some ⟨a, by
              have := ?_ ; exact this⟩
          | .inr _ => none)
        (by
          intro x y hx hy; cases x <;> cases y <;> simp at hx hy ⊢) := by
  sorry
