import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-- If `f : ℝ → ℝ` is continuous and bounded on every compact set, then it is locally bounded. -/
theorem Continuous.locally_bounded_of_bounded_on_compacts
    {f : ℝ → ℝ} (hf : Continuous f)
    (hK : ∀ K : Set ℝ, IsCompact K → ∃ M, ∀ x ∈ K, |f x| ≤ M) :
    ∀ x, ∃ r > 0, ∃ M, ∀ y, |y - x| ≤ r → |f y| ≤ M := by
  intro x
  use 1
  constructor
  · norm_num
  · -- Now we need to find M
    have h1 : IsCompact (Set.Icc (x - 1) (x + 1)) := by
      apply isCompact_Icc
    have h2 := hK (Set.Icc (x - 1) (x + 1)) h1
    rcases h2 with ⟨M, hM⟩
    use M
    intro y hy
    have h3 : y ∈ Set.Icc (x - 1) (x + 1) := by
      have h4 : x - 1 ≤ y := by
        linarith [abs_le.mp hy]
      have h5 : y ≤ x + 1 := by
        linarith [abs_le.mp hy]
      exact ⟨h4, h5⟩
    specialize hM y h3
    simpa using hM