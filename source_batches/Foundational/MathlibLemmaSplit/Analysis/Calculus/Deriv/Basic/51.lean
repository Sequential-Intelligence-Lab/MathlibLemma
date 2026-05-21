import Mathlib

lemma derivWithin_eq_deriv_of_subset_closure
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {f : 𝕜 → 𝕜} {s t : Set 𝕜} {x : 𝕜}
    (hst : s ⊆ closure t) (hx : x ∈ interior t)
    (h : DifferentiableAt 𝕜 f x) :
    derivWithin f s x = deriv f x := by
  sorry
