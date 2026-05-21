import Mathlib

lemma derivWithin_congr_of_subset_closure
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {f g : 𝕜 → 𝕜} {s : Set 𝕜} {x : 𝕜}
    (hfg : EqOn f g s) (hs : IsClosed s) (hx : x ∈ s)
    (hf : DifferentiableWithinAt 𝕜 f s x)
    (hg : DifferentiableWithinAt 𝕜 g s x) :
    derivWithin f s x = derivWithin g s x := by
  sorry
