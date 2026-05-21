import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {ι 𝕜 E : Type*}
variable [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
variable [Fintype ι]

theorem OrthonormalBasis.repr_mul
    (b : OrthonormalBasis ι 𝕜 E) (c : 𝕜) (x : E) :
    b.repr (c • x) = c • b.repr x := by
  simp [LinearMap.map_smul]