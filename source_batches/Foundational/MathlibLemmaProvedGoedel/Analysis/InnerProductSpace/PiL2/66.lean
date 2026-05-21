import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Pi.orthonormalBasis_orthonormal
    {𝕜 : Type*} [RCLike 𝕜]
    {η : Type*} [Fintype η] {ι : η → Type*} [∀ i, Fintype (ι i)]
    {E : η → Type*} [∀ i, NormedAddCommGroup (E i)]
    [∀ i, InnerProductSpace 𝕜 (E i)]
    (B : ∀ i, OrthonormalBasis (ι i) 𝕜 (E i)) :
    Orthonormal 𝕜 (Pi.orthonormalBasis B) := by
  have h_main : Orthonormal 𝕜 (Pi.orthonormalBasis B) := by
    sorry
  exact h_main