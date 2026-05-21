import Mathlib

lemma derivWithin_union_open_of_disjoint
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {s t : Set 𝕜} {x : 𝕜}
    (hs : IsOpen s) (ht : IsOpen t) (hdisj : Disjoint s t)
    (hx : x ∈ s ∪ t)
    (hfs : DifferentiableWithinAt 𝕜 f s x)
    (hft : DifferentiableWithinAt 𝕜 f t x) :
    derivWithin f (s ∪ t) x =
      if hx' : x ∈ s then derivWithin f s x else derivWithin f t x := by
  sorry
