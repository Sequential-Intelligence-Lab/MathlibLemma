import Mathlib

lemma OrthonormalBasis.repr_span_eq {b : OrthonormalBasis ι 𝕜 E}
    (s : Set ι) (x : E)
    (hx : x ∈ Submodule.span 𝕜 (b '' s)) :
    ∀ i ∉ s, b.repr x i = 0 := by
  sorry
