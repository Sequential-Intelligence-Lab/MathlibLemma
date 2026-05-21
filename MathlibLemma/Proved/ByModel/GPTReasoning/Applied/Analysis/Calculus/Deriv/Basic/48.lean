import Mathlib

lemma derivWithin_const_add'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (c : F) (f : 𝕜 → F) (s : Set 𝕜) :
    derivWithin (fun x => c + f x) s = fun x => derivWithin f s x := by
  classical
  -- Prove equality of functions by pointwise equality
  ext x
  -- Use the existing lemma about the derivative of a constant plus a function
  simpa using
    (derivWithin_const_add (c := c) (f := f) (s := s) (x := x))