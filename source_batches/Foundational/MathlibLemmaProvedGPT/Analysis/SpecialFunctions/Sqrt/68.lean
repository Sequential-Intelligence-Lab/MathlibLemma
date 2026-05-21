import Mathlib

lemma sqrt_preimage_Ioi (s : Set ℝ) :
    Real.sqrt ⁻¹' (s ∩ Set.Ioi 0) = {x | 0 < x ∧ √x ∈ s} := by
  ext x
  simp [Set.preimage, Set.mem_inter_iff, Set.mem_Ioi, and_left_comm, and_comm, and_assoc]