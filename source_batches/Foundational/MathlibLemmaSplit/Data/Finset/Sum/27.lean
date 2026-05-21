import Mathlib

lemma disjSum_filter_map_right {α β γ}
    (g : β → Option γ) (s : Finset α) (t : Finset β)
    (h : ∀ x y, g x = some y → g x = g x → x = x) :
    s.disjSum (t.filterMap g h) =
      (s.disjSum t).filterMap (Sum.elim (fun _ => none) g) (by
        intro x y hx hy; cases x <;> cases y <;> simp at hx hy ⊢) := by
  sorry
