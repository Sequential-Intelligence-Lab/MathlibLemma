import Mathlib

lemma OrthonormalBasis.mem_span_iff_repr_support {b : OrthonormalBasis ι 𝕜 E}
    (s : Set ι) (x : E) :
    x ∈ Submodule.span 𝕜 (b '' s) ↔
      ∀ i, b.repr x i ≠ 0 → i ∈ s := by
  sorry
