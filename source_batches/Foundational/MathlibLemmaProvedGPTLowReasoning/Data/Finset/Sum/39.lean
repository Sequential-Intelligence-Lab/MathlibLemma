import Mathlib

lemma toRight_image_inl {α β} [DecidableEq (α ⊕ β)] (s : Finset α) :
    (s.image Sum.inl : Finset (α ⊕ β)).toRight = ∅ := by
  classical
  apply Finset.eq_empty_iff_forall_not_mem.mpr
  intro b hb
  -- From membership in toRight, get membership of Sum.inr b in the original finset
  have hb' : Sum.inr b ∈ (s.image Sum.inl : Finset (α ⊕ β)) :=
    (Finset.mem_toRight).1 hb
  -- But elements of image Sum.inl are all of the form Sum.inl a
  rcases Finset.mem_image.mp hb' with ⟨a, ha, h⟩
  -- Impossible: Sum.inl a = Sum.inr b
  cases h