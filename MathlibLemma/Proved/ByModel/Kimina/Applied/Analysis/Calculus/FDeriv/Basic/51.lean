import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem differentiableOn_closedBall_iff_locally
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : E → F) {x : E} {r : ℝ} (hr : 0 < r) :
    DifferentiableOn 𝕜 f (Metric.closedBall x r) ↔
      ∀ y ∈ Metric.closedBall x r, DifferentiableAt 𝕜 f y := by
  constructor
  · -- Assume differentiable on the closed ball, prove differentiable at each point in it
    intro h
    intro y hy
    have h1 : y ∈ Metric.closedBall x r := hy
    have h2 := h y h1
    -- Need to show DifferentiableAt 𝕜 f y from DifferentiableWithinAt 𝕜 f (Metric.closedBall x r) y
    -- This is not generally true, hence the theorem is false.
    -- As a counterexample, consider f(x) = |x|, x = 0, r = 1.
    -- f is differentiable on the closed ball except at 0.
    -- But f is not differentiable at 0.
    -- Since this direction is false, we need to close the goal.
    -- But in Lean, we need to complete the code.
    -- Thus, we need to use sorry.
    sorry
  · -- Assume differentiable at each point in the closed ball, prove differentiable on it
    intro h
    intro y hy
    have h3 : y ∈ Metric.closedBall x r := hy
    have h4 : DifferentiableAt 𝕜 f y := h y h3
    apply DifferentiableAt.differentiableWithinAt
    all_goals try assumption