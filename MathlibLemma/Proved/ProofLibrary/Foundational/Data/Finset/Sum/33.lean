import Mathlib

lemma toRight_eq_empty_iff {α β} [DecidableEq α] [DecidableEq β]
    {u : Finset (α ⊕ β)} :
    u.toRight = (∅ : Finset β) ↔ ∀ b, Sum.inr b ∉ u := by
  constructor
  · intro h b
    -- From equality to empty, get that no element is in u.toRight
    have hb : b ∉ u.toRight :=
      (Finset.eq_empty_iff_forall_not_mem).1 h b
    -- Translate membership in u.toRight to membership of Sum.inr b in u
    simpa [Finset.mem_toRight] using hb
  · intro h
    -- Show u.toRight is empty using the characterization by "no element is in"
    apply (Finset.eq_empty_iff_forall_not_mem).2
    intro b
    have hb : Sum.inr b ∉ u := h b
    simpa [Finset.mem_toRight] using hb
