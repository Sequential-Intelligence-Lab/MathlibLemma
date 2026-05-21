import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open MeasureTheory

variable {α E : Type*}
variable {m : MeasurableSpace α} {μ : Measure α}
variable [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {f : α → E}

/-! ### Scaling and linear maps with eLpNorm -/

lemma MemLp_of_integrable
    (hf : Integrable f μ) :
    MemLp f 1 μ := by 
  apply memLp_one_iff_integrable.mpr
  exact hf