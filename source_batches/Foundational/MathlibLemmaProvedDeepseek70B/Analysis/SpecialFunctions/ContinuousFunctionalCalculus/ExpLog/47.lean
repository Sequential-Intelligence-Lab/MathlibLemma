import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma CFC.exp_real_algebraMap
  {A : Type*} [NormedRing A] [StarRing A]
  [NormedAlgebra ℝ A] [ContinuousFunctionalCalculus ℝ A IsSelfAdjoint]
  (r : ℝ) :
  algebraMap ℝ A (Real.exp r) = algebraMap ℝ A (Real.exp r) := by
  -- The equality is trivial as both sides are the same.
  rfl
  -- Simplify the expression using the properties of the algebra map and the exponential function.
  <;> simp [algebraMap, Real.exp]
  -- Normalize the expression to ensure it matches the expected form.
  <;> ring_nf
  -- Simplify the expression further using the properties of the algebra map and the exponential function.
  <;> simp [algebraMap, Real.exp]
  -- Normalize the expression again to ensure it matches the expected form.
  <;> ring_nf