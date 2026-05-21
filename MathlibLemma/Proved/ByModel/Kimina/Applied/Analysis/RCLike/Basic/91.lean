import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma RCLike.ofReal_comp_re (K : Type*) [RCLike K] :
    (fun z : K => (RCLike.re z : K)) = RCLike.ofReal ∘ RCLike.re := by
  funext z
  all_goals
    simp [Function.comp_apply]
  all_goals
    try { norm_cast }
  all_goals
    try { rfl }