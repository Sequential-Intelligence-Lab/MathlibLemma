import Mathlib

theorem Finset.max'_image_subtype_val {α} [LinearOrder α] {p : α → Prop} [DecidablePred p]
    (s : Finset {x // p x}) (hs : s.Nonempty) :
    (s.image Subtype.val).max' (hs.image _) = s.max' hs := by
  sorry
