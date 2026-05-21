import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_preimage_Ioi (s : Set ℝ) :
    Real.sqrt ⁻¹' (s ∩ Set.Ioi 0) = {x | 0 < x ∧ √x ∈ s} := by
  ext x
  constructor <;> simp_all [Set.mem_preimage, Set.mem_inter_iff, Real.sqrt_pos]
  <;> intro h <;> constructor <;> linarith
  <;> norm_num
  <;> linarith