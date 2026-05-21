import Mathlib

lemma card_toLeft_lt_card {α β} {u : Finset (α ⊕ β)} :
    u.toLeft.card < u.card → u.toRight.Nonempty := by
  intro h
  -- Work by contradiction: assume `u.toRight` is not nonempty.
  by_contra hRight
  -- From `¬ u.toRight.Nonempty`, deduce `u.toRight = ∅`.
  have hEmpty : u.toRight = (∅ : Finset β) := by
    -- `Finset.not_nonempty_iff_eq_empty : ¬ s.Nonempty ↔ s = ∅`
    simpa [Finset.not_nonempty_iff_eq_empty] using hRight
  -- Then the cardinality of the right part is zero.
  have hCardRight : u.toRight.card = 0 := by
    simpa [hEmpty]
  -- Use the cardinality decomposition lemma:
  -- `card_toLeft_add_card_toRight : u.toLeft.card + u.toRight.card = u.card`
  have hSum : u.toLeft.card + u.toRight.card = u.card :=
    Finset.card_toLeft_add_card_toRight (u := u)
  -- From this and `u.toRight.card = 0`, deduce `u.toLeft.card = u.card`.
  have hEq : u.toLeft.card = u.card := by
    have : u.toLeft.card + 0 = u.card := by
      simpa [hCardRight] using hSum
    simpa [Nat.add_zero] using this
  -- Now rewrite the strict inequality using `hEq` and get a contradiction.
  have h' : u.toLeft.card < u.toLeft.card := by
    simpa [hEq] using h
  have hcontr : ¬ u.toLeft.card < u.toLeft.card := lt_irrefl _
  exact hcontr h'