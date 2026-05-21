import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma RCLike.ofReal_comp_im (K : Type*) [RCLike K] :
    (fun z : K => (RCLike.im z : K)) = RCLike.ofReal ∘ RCLike.im := by
  ext
  -- For any complex number z, we need to show that im(z) = ofReal(im(z)).
  -- The `ext` tactic extends the equality to the imaginary part of z.
  simp [RCLike.ofReal_im]
  -- Simplify the expression using the property `RCLike.ofReal_im`, which states that ofReal(im(z)) = im(z).
  -- This property holds because `ofReal` maps the imaginary part of z (a real number) to a complex number with the same real part and zero imaginary part.
  <;> rfl