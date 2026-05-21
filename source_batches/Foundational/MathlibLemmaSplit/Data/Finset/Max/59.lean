import Mathlib

theorem Finset.min'_image_subtype_val {α} [LinearOrder α] {p : α → Prop} [DecidablePred p]
    (s : Finset {x // p x}) (hs : s.Nonempty) :
    (s.image Subtype.val).min' (hs.image _) = s.min' hs := by
  sorry
