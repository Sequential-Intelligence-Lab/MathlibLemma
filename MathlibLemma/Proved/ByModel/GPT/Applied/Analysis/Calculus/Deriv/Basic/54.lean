import Mathlib

lemma deriv_comp_id'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (x : 𝕜) :
    deriv (fun y => f y) x = deriv f x := by
  -- `(fun y => f y)` is extensionally equal to `f`
  have h : (fun y => f y) = f := by
    funext y
    rfl
  -- Rewrite using this equality
  simpa [h]