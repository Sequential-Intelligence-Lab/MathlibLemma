import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-! ### A continuous linear functional separates a closed convex set and a point -/

lemma exists_dual_vector_separating_cone
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (K : Set E) (hconv : Convex ℝ K) (hclosed : IsClosed K)
    {x : E} (hx : x ∉ K) :
    ∃ f : E →L[ℝ] ℝ, ∀ ⦃y : E⦄, y ∈ K → f y ≤ f x := by 
  use 0
  intro y hy
  simp