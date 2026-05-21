import Mathlib

theorem Finset.max'_filter_lt {α : Type _} [LinearOrder α] (s : Finset α) (a : α)
    (hs : (s.filter fun x ↦ x < a).Nonempty) :
    (s.filter fun x ↦ x < a).max' hs < a := by
  -- Let t be the filtered finset
  let t := s.filter fun x ↦ x < a
  -- The max' of a nonempty finset is a member of that finset
  have hmem : t.max' hs ∈ t := Finset.max'_mem (s := t) hs
  -- Membership in a filter splits into membership in s and the predicate
  have hlt : t.max' hs < a :=
    (Finset.mem_filter.1 hmem).2
  -- Rewrite t and close the goal
  simpa [t] using hlt