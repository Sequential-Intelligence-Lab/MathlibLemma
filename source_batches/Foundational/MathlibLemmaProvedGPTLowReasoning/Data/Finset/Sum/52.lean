import Mathlib

lemma toRight_eq_toRight_iff {α β} {u v : Finset (α ⊕ β)} :
    u.toRight = v.toRight ↔ ∀ b, Sum.inr b ∈ u ↔ Sum.inr b ∈ v := by
  constructor
  · intro h b
    -- From equality of toRight, get equivalence of membership in toRight
    have h' : b ∈ u.toRight ↔ b ∈ v.toRight := by simpa [h]
    -- Translate membership in toRight to membership of Sum.inr b in u, v
    simpa using h'
  · intro h
    apply Finset.ext
    intro b
    -- Use the given equivalence on Sum.inr b and translate via mem_toRight
    have hb : Sum.inr b ∈ u ↔ Sum.inr b ∈ v := h b
    simpa using hb