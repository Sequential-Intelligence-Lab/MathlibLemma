import Mathlib

lemma card_toRight_lt_card {α β} {u : Finset (α ⊕ β)} :
    u.toRight.card < u.card → u.toLeft.Nonempty := by
  classical
  intro h
  by_contra hne
  -- From `¬ Nonempty` get that `toLeft` is actually empty
  have hEmpty : u.toLeft = (∅ : Finset α) := by
    simpa [Finset.nonempty_iff_ne_empty] using hne
  -- Hence its cardinality is zero
  have h0 : u.toLeft.card = 0 := by
    simpa [hEmpty]
  -- Total cardinality is the sum of left and right parts
  have hsum : u.toLeft.card + u.toRight.card = u.card :=
    u.card_toLeft_add_card_toRight
  -- With `toLeft.card = 0`, we get `toRight.card = u.card`
  have hEq : u.toRight.card = u.card := by
    simpa [h0, zero_add] using hsum
  -- This contradicts the strict inequality assumption
  have hge : u.toRight.card ≥ u.card := ge_of_eq hEq
  exact (not_lt_of_ge hge) h
