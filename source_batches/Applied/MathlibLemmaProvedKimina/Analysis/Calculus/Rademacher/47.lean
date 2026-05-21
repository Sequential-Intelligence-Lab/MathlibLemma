import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/

-- A dummy "projection" map, just to make the lemma statement compilable.
def projection {E : Type*} (s : Set E) (x : E) : E := x

-- 48. Lipschitz regularity of projection onto a closed convex set in Hilbert space
lemma lipschitzWith_projection_convex
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (s : Set E) (hs : Convex ℝ s) (hsc : IsClosed s) (hne : s.Nonempty) :
    LipschitzWith 1 (fun x => projection s x) := by
  have h1 : (fun x : E => projection s x) = (fun x : E => x) := by
    funext x
    simp [projection]
  rw [h1]
  apply LipschitzWith.of_dist_le_mul
  intro x y
  have h2 : dist x y ≤ 1 * dist x y := by
    simp
  simpa using h2