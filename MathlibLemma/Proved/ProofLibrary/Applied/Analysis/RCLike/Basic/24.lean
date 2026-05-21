import Mathlib

lemma RCLike.re_smul_real {K E : Type*} [RCLike K] [NormedAddCommGroup E] [NormedSpace K E]
    (x : ℝ) (z : K) :
    RCLike.re (x • z : K) = x * RCLike.re z := by
  -- Express everything via the continuous linear map `reCLM`.
  -- On ℝ, scalar multiplication `•` is definitionally multiplication `*`,
  -- so we can state the goal using `•` on the right-hand side.
  change RCLike.reCLM (x • z) = x • RCLike.reCLM z
  -- Now use ℝ-linearity of `reCLM` with respect to scalar multiplication.
  simpa using (RCLike.reCLM.map_smulₛₗ x z)
