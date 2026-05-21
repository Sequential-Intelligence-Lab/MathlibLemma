import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.Odd.mul {N : ℕ} [NeZero N]
    {f g : ZMod N → ℂ} (hf : f.Odd) (hg : g.Odd) :
    (fun x ↦ f x * g x).Even := by
  -- Unfold the definition of evenness for the product function
  unfold Function.Even
  -- Unfold the definitions of oddness for f and g
  unfold Function.Odd at hf hg
  -- Now prove the defining property of evenness pointwise
  intro x
  change f (-x) * g (-x) = f x * g x
  calc
    f (-x) * g (-x)
        = (-f x) * (-g x) := by
          simpa [hf x, hg x]
    _   = f x * g x := by
          simp