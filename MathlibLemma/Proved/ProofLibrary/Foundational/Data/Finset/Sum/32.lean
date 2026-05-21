import Mathlib

lemma toLeft_eq_empty_iff {α β} {u : Finset (α ⊕ β)} :
    u.toLeft = (∅ : Finset α) ↔ ∀ a, Sum.inl a ∉ u := by
  classical
  constructor
  · intro h a
    -- From equality with empty, no element belongs to `u.toLeft`.
    have : a ∉ u.toLeft := by simpa [h]
    intro ha
    -- Translate membership of `Sum.inl a` in `u` to membership of `a` in `u.toLeft`.
    apply this
    simpa using ha
  · intro h
    -- Use characterization of empty finset.
    apply Finset.eq_empty_iff_forall_not_mem.mpr
    intro a ha
    -- `ha : a ∈ u.toLeft` corresponds to `Sum.inl a ∈ u`.
    have : Sum.inl a ∈ u := by simpa using ha
    -- Contradiction with the hypothesis `h`.
    exact h a this
