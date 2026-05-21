import Mathlib

lemma OrthonormalBasis.repr_orthogonalProjection (b : OrthonormalBasis ι 𝕜 E)
    (U : Submodule 𝕜 E) [CompleteSpace U] (x : E) :
    b.repr (U.orthogonalProjection x) =
      PiLp.map 2 (fun i => (U.subtypeL).orthogonalProjection) (b.repr x) := by
  sorry
