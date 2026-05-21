import Mathlib

lemma OrthonormalBasis.repr_eq_single_sum (b : OrthonormalBasis ι 𝕜 E) (x : E) :
    b.repr x = PiLp.toLp 2 (fun i => ⟪b i, x⟫) := by
  sorry
