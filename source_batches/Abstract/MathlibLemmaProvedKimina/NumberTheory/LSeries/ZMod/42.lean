import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat



/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.Even.mul {N : ℕ} [NeZero N]
    {f g : ZMod N → ℂ} (hf : f.Even) (hg : g.Even) :
    (fun x ↦ f x * g x).Even := by
  unfold Function.Even
  intro x
  have h1 : f (-x) = f x := hf x
  have h2 : g (-x) = g x := hg x
  simp [h1, h2]
  all_goals ring