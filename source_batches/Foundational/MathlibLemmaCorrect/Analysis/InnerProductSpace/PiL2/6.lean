import Mathlib

lemma EuclideanSpace.single_orthonormal (ι : Type*) [Fintype ι] [DecidableEq ι] :
    Orthonormal 𝕜 (fun i : ι => EuclideanSpace.single i (1 : 𝕜)) := by
  sorry
