import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma RCLike.re_ofReal (K : Type*) [RCLike K] (x : ℝ) :
    RCLike.re (RCLike.ofReal x : K) = x := by
  simpa using RCLike.ofReal_re x