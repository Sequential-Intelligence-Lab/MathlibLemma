import Mathlib

lemma RCLike.im_comp_ofReal (K : Type*) [RCLike K] :
    RCLike.im ∘ (fun x : ℝ => (x : K)) = fun _ => (0 : ℝ) := by
  funext x
  -- We now need to show: RCLike.im ((x : ℝ) : K) = 0
  simpa using (RCLike.im_ofReal x)