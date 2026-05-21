import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma closedBall_subset_preimage_norm_le
    {E : Type*} [NormedAddCommGroup E] [NormedSpace K E]
    (x : E) (r : ℝ) :
    Metric.closedBall x r ⊆ {y : E | ‖y‖ ≤ ‖x‖ + r} := by
  intro y hy
  have hy' : ‖y - x‖ ≤ r := by
    simpa using (mem_closedBall_iff_norm.mp hy)
  have hdecomp : y = (y - x) + x := by
    abel_nf
  calc
    ‖y‖ = ‖(y - x) + x‖ := by rw [hdecomp]
    _ ≤ ‖y - x‖ + ‖x‖ := norm_add_le _ _
    _ ≤ ‖x‖ + r := by linarith
