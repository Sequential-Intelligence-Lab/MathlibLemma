import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {E : Type _} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem taylorCoeffWithin_zero (f : ℝ → E) (s : Set ℝ) (x₀ : ℝ) :
    taylorCoeffWithin f 0 s x₀ = f x₀ := by 
  simp [taylorCoeffWithin, Nat.factorial, Function.iterate_zero_apply, one_smul]