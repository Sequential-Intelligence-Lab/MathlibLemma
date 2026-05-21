import Mathlib

lemma disjSum_filter_map_left {α β γ}
    (f : α → Option γ) (s : Finset α) (t : Finset β)
    (h : ∀ x y, f x = some y → f x = f x → x = x) :
    (s.filterMap f h).disjSum t =
      (s.disjSum t).filterMap (Sum.elim f fun _ => none) (by
        intro x y hx hy; cases x <;> cases y <;> simp at hx hy ⊢) := by
  sorry
