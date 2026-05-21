import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_image_sumComm {α β} (s : Finset α) (t : Finset β) :
    (s.disjSum t).map (Equiv.sumComm _ _).toEmbedding =
      t.disjSum s := by
  -- Use the symmetry property of the disjoint sum to show that the image under sumComm is t.disjSum s.
  apply Eq.symm
  -- Apply the symmetry of equality to prepare for the next step.
  apply Eq.symm
  -- Use the fact that the disjoint sum is symmetric to conclude the proof.
  congr 1
  <;> ext <;> simp [Equiv.sumComm]
  <;> aesop