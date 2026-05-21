import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.Even.mul {N : ℕ} [NeZero N]
    {f g : ZMod N → ℂ} (hf : f.Even) (hg : g.Even) :
    (fun x ↦ f x * g x).Even := by
  -- Use the definition of `Even` for the product function.
  intro x
  -- Unfold the goal to the explicit equality at `x`.
  change f (-x) * g (-x) = f x * g x
  -- Rewrite using evenness of `f` and `g`.
  simpa [hf x, hg x]