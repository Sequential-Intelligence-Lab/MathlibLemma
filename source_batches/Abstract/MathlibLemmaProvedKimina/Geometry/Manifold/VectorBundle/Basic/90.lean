import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open scoped Manifold Bundle Topology ContDiff

universe uK uM uF

variable {𝕜 : Type uK} {M : Type uM} {F : Type uF}
variable {n : WithTop ℕ∞}

theorem Bundle.contMDiff_pullback_trivial_iso
    [NontriviallyNormedField 𝕜]
    [NormedAddCommGroup M] [NormedSpace 𝕜 M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : M → M) (hf : ContMDiff (𝓘(𝕜, M)) (𝓘(𝕜, M)) n f) :
    ContMDiff ((𝓘(𝕜, M)).prod (𝓘(𝕜, F)))
      ((𝓘(𝕜, M)).prod (𝓘(𝕜, F))) n
      (fun p : M × F => p) := by
  have h1 : (fun p : M × F => p) = id := by
    funext
    all_goals simp
  rw [h1]
  apply contMDiff_id